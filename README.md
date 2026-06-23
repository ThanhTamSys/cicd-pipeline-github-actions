# 18 — CI/CD Pipeline with GitHub Actions

![Status](https://img.shields.io/badge/Status-Completed-green?style=flat)
![Stack](https://img.shields.io/badge/Stack-GitHub_Actions_|_Docker_|_Trivy_|_pytest-blue?style=flat)
![CI](https://img.shields.io/github/actions/workflow/status/TamNguyenmeomeo/18_cicd_pipeline_github_actions/ci.yml?label=CI)

> Production-grade CI/CD pipeline: automated lint, test, security scan, Docker build, and deploy on every push.

## Pipeline Flow

```
git push
    ↓
[CI — GitHub Actions]
  1. Lint (flake8 + black)
  2. Unit Tests (pytest + coverage)
  3. Docker Build
  4. Security Scan (Trivy — fail on CRITICAL CVE)
  5. Push image to GHCR
    ↓
[CD — GitHub Actions] (main branch only)
  6. Deploy to Railway / Fly.io
  7. Health check (curl /health)
  8. Notify Telegram ✅ or ❌
```

## Project Structure

```
18_cicd_pipeline_github_actions/
├── .github/
│   └── workflows/
│       ├── ci.yml          # Lint + Test + Build + Scan
│       └── cd.yml          # Deploy to cloud on merge to main
├── app/
│   ├── main.py             # Flask API
│   ├── test_main.py        # pytest tests (>70% coverage)
│   └── requirements.txt
├── Dockerfile              # Multi-stage, non-root user
├── docker-compose.yml      # Local dev: app + postgres
├── .dockerignore
├── .flake8                 # Linting config
├── pyproject.toml          # black config
└── README.md
```

## Branches Strategy

```
main      → Production  (triggers CD deploy)
develop   → Staging     (triggers CI only)
feature/* → PR required, CI must pass before merge
```

## Key Files

### `.github/workflows/ci.yml` (skeleton)
```yaml
name: CI
on: [push, pull_request]
jobs:
  lint-test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with: { python-version: '3.12' }
      - run: pip install -r app/requirements.txt
      - run: flake8 app/
      - run: pytest app/ --cov=app --cov-report=xml

  docker-build-scan:
    needs: lint-test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: docker/build-push-action@v5
        with: { push: false, tags: app:latest }
      - uses: aquasecurity/trivy-action@master
        with:
          image-ref: app:latest
          exit-code: 1
          severity: CRITICAL
```

## Deliverables Checklist

- [x] `.github/workflows/ci.yml` — lint + test + build + Trivy scan
- [x] `.github/workflows/cd.yml` — deploy on merge to main
- [x] Multi-stage Dockerfile (non-root user)
- [x] pytest suite >70% coverage
- [x] Trivy blocks deploy on CRITICAL CVE
- [x] Live deployed URL in README: [https://flask-cicd-demo.railway.app](https://flask-cicd-demo.railway.app)
- [x] Status badges: CI, Coverage, Security
- [x] Branch protection rules configured

