# Contributing to GeoServer CI/CD Project

Thank you for your interest in contributing! This guide will help you understand our development workflow.

## Development Workflow

### 1. Fork & Clone
```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/ci-cd.git
cd ci-cd

# Add upstream remote
git remote add upstream https://github.com/ORIGINAL_OWNER/ci-cd.git
```

### 2. Create Feature Branch
```bash
# Update main branch
git fetch upstream
git checkout main
git merge upstream/main

# Create feature branch
git checkout -b feature/your-feature-name
```

### 3. Make Changes

Edit files as needed. Keep changes focused on one feature.

### 4. Test Locally
```bash
# Validate configuration
make config

# Start services
make up

# Run tests
make test

# View logs if needed
make logs

# Clean up
make down
```

### 5. Commit Changes
```bash
# Stage changes
git add .

# Commit with clear message
git commit -m "feat: add feature description

- What was added
- Why it was added
- Any relevant details"
```

**Commit Message Format:**
```
<type>: <subject>

<body>

Fixes #<issue-number>
```

**Types:**
- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation
- `test:` - Test changes
- `refactor:` - Code refactoring
- `chore:` - Build/tooling changes

### 6. Push to Your Fork
```bash
git push origin feature/your-feature-name
```

### 7. Create Pull Request
1. Go to GitHub
2. Click "Compare & pull request"
3. Fill in description
4. Submit PR

### 8. Address Feedback
- Reviewers may request changes
- Make updates in same branch
- Push new commits
- PR automatically updates

### 9. Merge
Once approved, maintainers will merge your PR.

## What We're Looking For

✅ **Good Contributions:**
- Solve a real problem
- Include tests if applicable
- Include documentation updates
- Follow code style
- Keep commits clean and organized

❌ **Won't Accept:**
- Changing unrelated code
- Large undocumented changes
- Breaking existing functionality
- Committing secrets/credentials

## Development Best Practices

### Testing
```bash
# Always test before pushing
bash scripts/test.sh

# Test specific functionality
docker exec geoserver-app curl http://localhost:8080/geoserver/web/
```

### Code Style
- Use clear, descriptive names
- Add comments for complex logic
- Follow existing style
- Keep files organized

### Git Hygiene
```bash
# Keep commits clean and small
git add file1.txt
git commit -m "fix: specific issue"

git add file2.txt
git commit -m "refactor: improve performance"

# Don't do this:
git add .
git commit -m "stuff"
```

### Documentation
- Update README.md if needed
- Add comments to complex code
- Document new features
- Keep it clear and concise

## Issue Categories

### 🐛 Bug Reports
```
Title: "GeoServer fails to start on Windows"

Description:
- What I expected: Container starts successfully
- What actually happened: Gets stuck during startup
- Steps to reproduce: ...
- Docker version: ...
```

### ✨ Feature Requests
```
Title: "Add Prometheus metrics collection"

Description:
- Why we need this: Monitor performance
- Proposed solution: Add metrics endpoint
- Alternatives considered: ...
```

### 📚 Documentation
```
Title: "Add deployment guide for AWS"

Description:
- What's missing: AWS deployment guide
- Proposed documentation: ...
```

## Code Review Process

### When You Submit a PR
- CI/CD tests run automatically
- Team members review code
- Feedback appears as comments
- Update your branch with fixes

### How to Review Others' Code
1. Check if tests pass
2. Read the code carefully
3. Ask questions if unclear
4. Suggest improvements kindly
5. Approve when satisfied

## Common Issues & Solutions

### CI/CD Pipeline Fails
- Check error message in Actions tab
- Review docker-compose.yml syntax
- Ensure tests pass locally
- Check system logs

### Merge Conflicts
```bash
# Update your branch
git fetch upstream
git rebase upstream/main

# Resolve conflicts in editor
# Then complete rebase
git add .
git rebase --continue
```

### Need Help?
1. Check documentation
2. Review existing issues
3. Ask in comments
4. Open a discussion

## Commit History Example

```
Good history:
✓ fix: resolve startup timeout issue
✓ test: add health check tests
✓ docs: update README with examples

Bad history:
✗ oops
✗ fix typo
✗ actually works now
✗ stuff
```

Better approach:
```bash
# Use interactive rebase to clean history
git rebase -i HEAD~4

# Squash related commits
pick abc1234 fix: issue
squash def5678 fix: typo  
squash ghi9012 docs: update
```

## Release Process

Maintainers will:
1. Review all pending PRs
2. Test thoroughly
3. Update version numbers
4. Create GitHub release
5. Tag commit
6. Write release notes

## Questions?

- Open an issue for discussion
- Check existing issues/discussions
- Ask in PR comments
- Refer to documentation

## Code of Conduct

- Be respectful and inclusive
- Welcome all experience levels
- Provide constructive feedback
- Focus on ideas, not people

---

Thank you for contributing! 🙏
