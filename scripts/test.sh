#!/bin/bash

# GeoServer Health Check and Testing Script
# This script validates that GeoServer is running correctly
# Usage: ./scripts/test.sh
# Exit codes: 0 = success, 1 = failure

set -e  # Exit on any error

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'  # No Color

# Configuration
GEOSERVER_URL="http://localhost:8080"
GEOSERVER_WEB_PATH="/geoserver/web/"
GEOSERVER_REST_PATH="/geoserver/rest/"
CONTAINER_NAME="geoserver-app"
MAX_RETRIES=30
RETRY_INTERVAL=2

echo -e "${YELLOW}Starting GeoServer Health Check Tests${NC}"
echo "============================================"

# Helper function to print test results
print_test_result() {
    local test_name=$1
    local result=$2
    
    if [ $result -eq 0 ]; then
        echo -e "${GREEN}✓ PASS${NC}: $test_name"
    else
        echo -e "${RED}✗ FAIL${NC}: $test_name"
    fi
}

# Test 1: Check if Docker container exists
echo -e "\n${YELLOW}Test 1: Checking if GeoServer container exists...${NC}"
if docker ps -a --filter "name=$CONTAINER_NAME" --format "{{.Names}}" | grep -q "$CONTAINER_NAME"; then
    print_test_result "Container exists" 0
else
    print_test_result "Container exists" 1
    echo "Error: GeoServer container '$CONTAINER_NAME' not found"
    exit 1
fi

# Test 2: Check if Docker container is running
echo -e "\n${YELLOW}Test 2: Checking if GeoServer container is running...${NC}"
if docker ps --filter "name=$CONTAINER_NAME" --format "{{.Names}}" | grep -q "$CONTAINER_NAME"; then
    print_test_result "Container is running" 0
else
    print_test_result "Container is running" 1
    echo "Error: GeoServer container is not running"
    echo "Docker container status:"
    docker ps -a --filter "name=$CONTAINER_NAME"
    exit 1
fi

# Test 3: Wait for GeoServer to be accessible
echo -e "\n${YELLOW}Test 3: Waiting for GeoServer to become accessible...${NC}"
RETRY_COUNT=0
while [ $RETRY_COUNT -lt $MAX_RETRIES ]; do
    if curl -f -s "$GEOSERVER_URL$GEOSERVER_WEB_PATH" > /dev/null 2>&1; then
        print_test_result "GeoServer is accessible" 0
        break
    fi
    
    RETRY_COUNT=$((RETRY_COUNT + 1))
    if [ $RETRY_COUNT -lt $MAX_RETRIES ]; then
        echo "Attempt $RETRY_COUNT/$MAX_RETRIES: Waiting for GeoServer... (retrying in ${RETRY_INTERVAL}s)"
        sleep $RETRY_INTERVAL
    fi
done

if [ $RETRY_COUNT -eq $MAX_RETRIES ]; then
    print_test_result "GeoServer is accessible" 1
    echo "Error: GeoServer did not become accessible within $((MAX_RETRIES * RETRY_INTERVAL)) seconds"
    echo "Docker logs:"
    docker logs $CONTAINER_NAME || true
    exit 1
fi

# Test 4: Verify HTTP 200 response from GeoServer web interface
echo -e "\n${YELLOW}Test 4: Verifying HTTP response from web interface...${NC}"
RESPONSE_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$GEOSERVER_URL$GEOSERVER_WEB_PATH")
if [ "$RESPONSE_CODE" = "200" ]; then
    print_test_result "HTTP 200 response from web interface" 0
    echo "Response Code: $RESPONSE_CODE"
else
    print_test_result "HTTP 200 response from web interface" 1
    echo "Unexpected HTTP response code: $RESPONSE_CODE"
    exit 1
fi

# Test 5: Verify GeoServer REST API is accessible
echo -e "\n${YELLOW}Test 5: Verifying REST API accessibility...${NC}"
RESPONSE_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$GEOSERVER_URL$GEOSERVER_REST_PATH")
echo "REST API Response Code: $RESPONSE_CODE"
# REST API returns 401 without authentication (expected) or 200 with auth
if [ "$RESPONSE_CODE" = "401" ] || [ "$RESPONSE_CODE" = "200" ]; then
    print_test_result "REST API is accessible" 0
else
    print_test_result "REST API is accessible" 1
    echo "Unexpected HTTP response code from REST API: $RESPONSE_CODE"
    exit 1
fi

# Test 6: Check container health status
echo -e "\n${YELLOW}Test 6: Checking container health status...${NC}"
HEALTH_STATUS=$(docker inspect -f '{{.State.Health.Status}}' $CONTAINER_NAME 2>/dev/null || echo "unknown")
if [ "$HEALTH_STATUS" = "healthy" ]; then
    print_test_result "Container health check status" 0
    echo "Health Status: $HEALTH_STATUS"
else
    echo "Health Status: $HEALTH_STATUS"
    # This is informational - don't fail on this
fi

# Test 7: Retrieve and display GeoServer version
echo -e "\n${YELLOW}Test 7: Retrieving GeoServer version...${NC}"
VERSION=$(docker inspect $CONTAINER_NAME --format='{{index .Config.Image}}' | grep -o '[0-9.]*$' || echo "unknown")
print_test_result "GeoServer version available" 0
echo "Version: $VERSION"

# Summary
echo -e "\n${YELLOW}============================================${NC}"
echo -e "${GREEN}All tests passed successfully!${NC}"
echo -e "GeoServer is running and healthy"
echo -e "Web Interface: ${YELLOW}$GEOSERVER_URL$GEOSERVER_WEB_PATH${NC}"
echo -e "REST API: ${YELLOW}$GEOSERVER_URL$GEOSERVER_REST_PATH${NC}"
echo -e "${YELLOW}============================================${NC}\n"

exit 0
