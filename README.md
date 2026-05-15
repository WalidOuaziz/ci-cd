# GeoServer CI/CD Pipeline - Professional GIS Infrastructure

A minimal but professional **CI/CD pipeline project** for deploying and testing GeoServer (Open Geospatial Foundation server) using Docker and GitHub Actions. This project demonstrates modern DevOps practices with a beginner-friendly approach.

**Perfect for:**
- Learning DevOps and CI/CD fundamentals
- Building a portfolio project
- Starting a GIS infrastructure deployment
- Understanding containerization and automation

---

## 📋 Project Overview

This project automates the deployment and testing of GeoServer, a powerful open-source server for sharing geospatial data. It includes:

✅ **Docker Compose** - Local development environment  
✅ **GitHub Actions** - Automated CI/CD pipeline  
✅ **Automated Tests** - Health checks and validation  
✅ **Professional Documentation** - Clear explanations and examples  

---

## 📁 Project Structure

```
ci-cd/
├── .github/
│   └── workflows/
│       └── ci.yml                  # GitHub Actions CI/CD workflow
├── scripts/
│   └── test.sh                     # Health check test script
├── docker-compose.yml              # Docker Compose configuration
├── README.md                        # This file
├── .gitignore                       # Git ignore rules
└── Makefile                         # Convenience commands (optional)
```

---

## 🚀 Quick Start

### Prerequisites

Make sure you have these installed:

- **Docker Desktop** - https://www.docker.com/products/docker-desktop
  - Includes Docker and Docker Compose
  - Works on Windows, macOS, and Linux
- **Git** - For version control
- **Bash/Shell** - For running scripts (built-in on macOS/Linux, Git Bash on Windows)

### Running Locally (3 steps)

```bash
# Step 1: Clone the repository
git clone <your-repo-url>
cd ci-cd

# Step 2: Start GeoServer container
docker-compose up -d

# Step 3: Access GeoServer
# Open in browser: http://localhost:8080/geoserver
# Default credentials: admin / geoserver
```

**That's it!** GeoServer is now running.

### Verify Installation

```bash
# Run the health check tests
bash scripts/test.sh

# Or check individual components
docker ps                          # See running containers
docker logs geoserver-app          # View GeoServer logs
docker-compose down                # Stop containers
```

---

## 📖 File Explanations

### `docker-compose.yml`

**Purpose:** Defines the Docker container configuration for local development

**Key Components:**
- **Image:** `geoserver:2.23.0` - Stable, long-term supported version
- **Port:** `8080:8080` - Exposes GeoServer web interface
- **Memory:** `256m` minimum, `512m` maximum Java heap
- **Volume:** Persistent storage for GeoServer data
- **Health Check:** Automatically verifies container is working

**When to modify:**
- Change GeoServer version
- Adjust memory allocation
- Add environment variables
- Mount additional volumes

---

### `.github/workflows/ci.yml`

**Purpose:** Defines the automated CI/CD pipeline that runs on GitHub

**Workflow Steps:**

1. **Trigger:** Runs on every push or pull request
2. **Checkout:** Downloads your code
3. **Validate:** Checks docker-compose.yml syntax
4. **Build:** Starts the Docker container
5. **Wait:** Gives GeoServer time to initialize (max 2 minutes)
6. **Tests Run:**
   - ✓ Container is running
   - ✓ HTTP endpoint returns 200
   - ✓ REST API is accessible
7. **Report:** Shows results in GitHub UI

**Test Coverage:**
- Container running status
- HTTP health checks
- REST API availability
- Configuration validation

---

### `scripts/test.sh`

**Purpose:** Local testing script to verify GeoServer is working

**Tests Performed:**
1. Container exists
2. Container is running
3. GeoServer is accessible
4. Web interface returns HTTP 200
5. REST API is responding
6. Container health status
7. Version information

**Usage:**
```bash
bash scripts/test.sh
```

**Exit codes:**
- `0` = All tests passed ✓
- `1` = At least one test failed ✗

---

### `README.md`

**Purpose:** Project documentation and guide

Contains:
- Quick start instructions
- Architecture explanation
- File documentation
- Troubleshooting guide
- Future improvements

---

### `.gitignore`

**Purpose:** Prevents accidentally committing unnecessary files

Ignored files include:
- Docker volumes and logs
- IDE configuration (.vscode, .idea)
- Environment files
- Python cache
- Build artifacts

---

## 🔄 CI/CD Flow Explained

### What Happens When You Push Code

```
1. Developer pushes code to GitHub
                ↓
2. GitHub detects push → triggers workflow
                ↓
3. GitHub Actions spins up Ubuntu environment
                ↓
4. Workflow runs two jobs in parallel:
   
   Job 1: TEST                    Job 2: LINT
   ├─ Validate config             ├─ Check files exist
   ├─ Start container             └─ Validate structure
   ├─ Wait for startup
   ├─ Run 7 health tests
   └─ Cleanup
                ↓
5. Results appear in GitHub UI
                ↓
6. Status check passes/fails
                ↓
7. Can merge when all checks pass ✓
```

### Example: Pull Request Integration

```
1. Create feature branch
2. Make changes
3. Push to GitHub
4. Create Pull Request
5. CI pipeline automatically runs
6. Tests must pass before merging
7. Collaborators see test results
8. Merge with confidence!
```

---

## 🛠️ Usage Examples

### Local Development

```bash
# Start services
docker-compose up -d

# View logs
docker logs geoserver-app

# Access GeoServer
# Browser: http://localhost:8080/geoserver

# Run tests
bash scripts/test.sh

# Stop services
docker-compose down

# View container status
docker ps

# Remove volumes (clean slate)
docker-compose down -v
```

### Using Makefile (if created)

```bash
# Start development environment
make up

# Run tests
make test

# Stop services
make down

# View logs
make logs
```

---

## 🧪 Testing Strategy

### Tests in GitHub Actions

| Test | Purpose | Method |
|------|---------|--------|
| Container Running | Verify Docker container is up | `docker ps` |
| HTTP 200 | Web interface is responding | `curl` HTTP check |
| REST API | API endpoints are accessible | `curl` REST endpoint |
| Config Valid | docker-compose.yml is valid | `docker-compose config` |
| Files Exist | Required files are present | `test -f` |

### Running Tests Locally

```bash
# Run full test suite
bash scripts/test.sh

# Single container check
docker ps --filter "name=geoserver-app"

# Single HTTP check
curl -I http://localhost:8080/geoserver/web/

# Check logs for errors
docker logs geoserver-app
```

---

## 🐛 Troubleshooting

### Container Won't Start

```bash
# Check logs
docker logs geoserver-app

# Verify Docker is running
docker ps

# Increase memory if needed
# Edit docker-compose.yml: JAVA_OPTS
```

### Port 8080 Already in Use

```bash
# Find process using port
lsof -i :8080  # macOS/Linux
netstat -ano | findstr :8080  # Windows

# Or change port in docker-compose.yml:
# ports:
#   - "8081:8080"  # Use 8081 instead
```

### Health Check Failing

```bash
# Give it more time to start
sleep 30

# Manual health check
curl -f http://localhost:8080/geoserver/web/

# View startup logs
docker logs geoserver-app --follow

# Check Docker disk space
docker system df
```

### GitHub Actions Failing

1. Check workflow file syntax: `.github/workflows/ci.yml`
2. View run logs in GitHub: Actions tab → Click failed run
3. Common issues:
   - Docker not available on runner
   - Port conflicts
   - Network timeouts

---

## 📚 Architecture Diagram

```
┌─────────────────────────────────────┐
│      Developer Pushes Code          │
└─────────────┬───────────────────────┘
              │
              ▼
┌─────────────────────────────────────┐
│   GitHub Receives Push (Webhook)    │
└─────────────┬───────────────────────┘
              │
              ▼
┌─────────────────────────────────────┐
│ GitHub Actions Triggers Workflow    │
└─────────────┬───────────────────────┘
              │
        ┌─────┴─────┐
        ▼           ▼
    ┌────────┐  ┌────────┐
    │ TEST   │  │ LINT   │
    │ JOB    │  │ JOB    │
    └────────┘  └────────┘
        │           │
        ▼           ▼
    ┌────────────────────┐
    │  All Tests Pass?   │
    └────────┬───────────┘
             │
        ┌────┴────┐
        ▼         ▼
    PASS ✓    FAIL ✗
        │         │
        ▼         ▼
   Merge OK   Block PR
```

---

## 🚀 Future Improvements

### Phase 1: Data Management
- [ ] Add PostGIS database for spatial data
- [ ] Create initialization scripts for data import
- [ ] Add database backup strategy

### Phase 2: Security
- [ ] Use GitHub Secrets for credentials
- [ ] Enable HTTPS/SSL support
- [ ] Implement authentication testing
- [ ] Add security scanning to CI/CD

### Phase 3: Monitoring
- [ ] Add Prometheus metrics collection
- [ ] Integrate with monitoring dashboard
- [ ] Add performance testing
- [ ] Track GeoServer logs

### Phase 4: Advanced Features
- [ ] Multi-container orchestration (Kubernetes)
- [ ] Automated deployments to cloud (AWS, Azure, GCP)
- [ ] Database migrations in CI/CD
- [ ] Geo-data layer testing

### Phase 5: Production Ready
- [ ] Environment-specific configurations
- [ ] Automated scaling
- [ ] Disaster recovery procedures
- [ ] Load testing

---

## 📊 DevOps Principles Applied

✅ **Infrastructure as Code** - Everything in docker-compose.yml  
✅ **Automation** - Tests run automatically on every push  
✅ **Version Control** - All configuration in Git  
✅ **Health Checks** - Built-in monitoring  
✅ **Documentation** - Clear and thorough  
✅ **Scalability** - Easy to extend  
✅ **Repeatability** - Same results every time  

---

## 🔗 Useful Resources

### Docker & Docker Compose
- [Docker Official Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)

### GeoServer
- [GeoServer Official Website](https://geoserver.org/)
- [GeoServer Docker Hub](https://hub.docker.com/r/geosolutionsit/geoserver)
- [GeoServer Documentation](https://geoserver.org/doc/stable/)

### CI/CD & GitHub Actions
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [GitHub Actions Best Practices](https://docs.github.com/en/actions/guides)

### GIS & Geospatial
- [Open Geospatial Consortium](https://www.ogc.org/)
- [GIS Fundamentals](https://www.usgs.gov/faqs/what-geographic-information-system-gis)

---

## 📝 Contributing

To contribute improvements:

1. Create a feature branch
2. Make changes
3. Test locally: `bash scripts/test.sh`
4. Push and create a Pull Request
5. Wait for CI/CD checks to pass
6. Request review from team

---

## 📄 License

This project is provided as-is for educational and portfolio purposes.

---

## 👨‍💻 About This Project

This is a **beginner-friendly DevOps project** designed for:
- Learning Docker containerization
- Understanding CI/CD pipelines
- Building portfolio projects
- GIS infrastructure basics

**Key Learning Outcomes:**
- Docker and Docker Compose fundamentals
- GitHub Actions workflow automation
- Shell scripting and testing
- DevOps and CI/CD concepts
- GIS server deployment

---

## ❓ FAQ

**Q: Do I need to pay for anything?**  
A: No! Docker Desktop is free. GitHub offers free CI/CD minutes. GeoServer is open-source and free.

**Q: How long does the CI/CD pipeline take?**  
A: Typically 3-5 minutes total (build + tests).

**Q: Can I use this in production?**  
A: This is a foundation. For production, add: authentication, SSL, database, monitoring, backups.

**Q: What if I'm not familiar with Docker?**  
A: The `docker-compose.yml` handles the complexity. Start by running `docker-compose up -d` and explore from there.

**Q: Can I use a different GeoServer version?**  
A: Yes! Edit the `image: geoserver:2.23.0` line in `docker-compose.yml`.

---

## 📞 Support

For issues or questions:
1. Check Troubleshooting section above
2. Review logs: `docker logs geoserver-app`
3. Check GitHub Actions run logs
4. Search error messages online
5. Consult GeoServer and Docker documentation

---

**Happy DevOps! 🚀**

Last Updated: May 15, 2026
