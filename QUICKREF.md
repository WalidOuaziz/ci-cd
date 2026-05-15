# GeoServer CI/CD - Quick Reference Guide

Fast lookup for common commands and procedures.

## 🚀 Quick Start

```bash
# Start
docker-compose up -d

# Access
# Browser: http://localhost:8080/geoserver
# Credentials: admin / geoserver

# Test
bash scripts/test.sh

# Stop
docker-compose down
```

## 📦 Docker Commands

### Basic
```bash
docker-compose up -d           # Start (background)
docker-compose up              # Start (foreground)
docker-compose down            # Stop
docker-compose restart         # Restart
docker-compose logs -f         # View logs (follow)
```

### Status
```bash
docker ps                       # List running containers
docker ps -a                    # List all containers
docker logs geoserver-app       # View logs
docker stats geoserver-app      # Monitor resource usage
docker inspect geoserver-app    # Detailed info
```

### Data
```bash
docker-compose down -v          # Remove volumes (cleanup)
docker volume ls                # List volumes
docker volume inspect geoserver_data  # Volume details
```

## 🧪 Testing Commands

```bash
# Full test suite
bash scripts/test.sh

# Individual checks
curl http://localhost:8080/geoserver/web/        # Web UI
curl -I http://localhost:8080/geoserver/rest/    # REST API
docker ps -f name=geoserver-app                  # Container status
```

## 🛠️ Using Makefile

```bash
make up              # Start
make down            # Stop
make restart         # Restart
make logs            # View logs
make test            # Run tests
make clean           # Clean up
make config          # Validate config
make help            # Show all commands
```

## 📝 File Editing

### Change Port
Edit `docker-compose.yml`:
```yaml
ports:
  - "8081:8080"  # Changed from 8080 to 8081
```

### Change Memory
Edit `docker-compose.yml`:
```yaml
environment:
  JAVA_OPTS: "-Xms512m -Xmx2g"  # Increased from 256m-512m
```

### Change GeoServer Version
Edit `docker-compose.yml`:
```yaml
image: geoserver:2.24.0  # Update version
```

## 🔍 Troubleshooting Commands

```bash
# Check if port is in use
lsof -i :8080                   # macOS/Linux
netstat -ano | findstr :8080    # Windows

# View full container output
docker logs geoserver-app --tail 100
docker logs geoserver-app --since 2h

# Detailed status
docker inspect geoserver-app | grep -A 5 Health

# Check disk space
docker system df

# Clean up unused data
docker system prune
```

## 📊 View Logs

```bash
# Real-time logs
docker logs -f geoserver-app

# Last 50 lines
docker logs --tail 50 geoserver-app

# Since specific time
docker logs --since 2024-01-01 geoserver-app

# Specific number of lines
docker logs -n 100 geoserver-app

# Timestamps included
docker logs -t geoserver-app
```

## 🔧 Development Workflow

```bash
# 1. Make changes
# Edit docker-compose.yml or test scripts

# 2. Test locally
docker-compose up -d
bash scripts/test.sh

# 3. Check for issues
docker logs geoserver-app

# 4. Stop
docker-compose down

# 5. Commit
git add .
git commit -m "feat: your changes"

# 6. Push
git push origin feature-branch
```

## 📋 Configuration Quick Ref

### docker-compose.yml Structure

```yaml
version: '3.8'              # Compose version
services:                   # Define services
  geoserver:               # Service name
    image: geoserver:2.23.0 # Docker image
    ports:                 # Port mapping
      - "8080:8080"
    environment:           # Env variables
      JAVA_OPTS: "-Xms256m -Xmx512m"
    volumes:               # Data mounting
      - geoserver_data:/opt/geoserver_data/data
    healthcheck:           # Health check
      test: ["CMD", "curl", "-f", "http://localhost:8080/geoserver/web/"]
volumes:                   # Define volumes
  geoserver_data:
```

## 🚨 Common Issues Quick Fix

| Problem | Solution |
|---------|----------|
| Port 8080 in use | Change port in docker-compose.yml |
| Out of memory | Increase JAVA_OPTS -Xmx value |
| Slow startup | Increase health check timeout |
| Can't access | Check `docker ps` - is it running? |
| Data lost | Use `docker-compose down` not `docker system prune` |

## 📚 File Reference

| File | Purpose | Edit When |
|------|---------|-----------|
| docker-compose.yml | Container config | Change port, memory, version |
| .github/workflows/ci.yml | CI/CD pipeline | Add new tests, change trigger |
| scripts/test.sh | Health checks | Add new test, change timeout |
| README.md | Documentation | Update instructions |
| Makefile | Shortcut commands | Add new make target |

## 🔗 Useful Links

- **GeoServer:** http://localhost:8080/geoserver
- **GitHub Actions:** https://github.com/username/repo/actions
- **Docker Docs:** https://docs.docker.com/
- **GeoServer Docs:** https://geoserver.org/doc/

## 💡 Pro Tips

1. **Save time:** Use Makefile commands instead of typing
2. **Debug faster:** Always check logs first
3. **Stay organized:** Use branches for features
4. **Test often:** Run tests before pushing
5. **Document changes:** Update README
6. **Clean up:** Use `docker system prune` periodically

## 🆘 Getting Help

```bash
# Show this guide
cat ARCHITECTURE.md

# Docker help
docker-compose --help
docker logs --help

# Check GitHub Actions
# Go to: github.com/username/repo/actions

# Search documentation
# README.md, DEPLOYMENT.md, ARCHITECTURE.md
```

---

**Updated:** May 15, 2026
