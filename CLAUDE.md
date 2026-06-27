# CI/CD Pipeline with GitHub Actions — Project Memory

This file guides AI agents on build, test, and style requirements for the CI/CD integration repository.

## 💻 Development Commands

- **Local Serve**: `docker-compose up --build`
- **Lint Code (Black)**: `black app/`
- **Lint Check (Flake8)**: `flake8 app/`
- **Run Unit Tests**: `pytest app/ --cov=app`

## 🧪 Testing and Validation

- **Verify local API endpoints**:
  - Home: `curl http://localhost:8000/`
  - Health: `curl http://localhost:8000/health`
- **Verify CI pipeline execution**: Push changes to test branch and monitor GitHub Actions logs.

## 🛠️ Code Style Guidelines

- **Linting Rules**: Enforce formatting via Black and code quality via Flake8 rules.
- **Testing**: Maintain >90% coverage on all endpoints inside `app/test_main.py`.
- **Security Check**: Keep Trivy scanner configuration inside `ci.yml` strictly focused on critical vulnerabilities with `ignore-unfixed: true`.
