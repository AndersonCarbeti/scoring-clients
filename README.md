# Projet 7 — Pret a depenser (scoring credit)

Ce dossier est structure pour la soutenance et regroupe :
- notebooks de modelisation
- artefacts modele + MLflow
- API FastAPI
- data drift Evidently
- CI/CD + Docker

## Structure

- `notebooks/` : notebooks modele + api_test
- `data/raw/` : datasets d origine
- `data/processed/` : datasets prepares
- `data/samples/` : echantillons clients pour l API
- `artifacts/` : modele champion + threshold/input columns
- `mlruns/` : tracking MLflow local
- `outputs/` : rapports (shap/evidently), exports
- `api/` : service FastAPI + tests + streamlit
- `.github/workflows/` : CI/CD
- `docker/` : Dockerfile
- `slides/` : supports de soutenance

## API

Voir `api/README.md`.

## Docker (build + run)

Prerequis (machine locale) :
- Docker Desktop installe et lance
- Verifier : `docker --version`

```bash
docker build -f docker/Dockerfile -t pret-a-depenser-api .
docker run -p 8000:8000 pret-a-depenser-api
```

Script rapide :
```bash
./scripts/run_docker.sh
```

Validation complete (build no-cache + tests endpoints + logs) :
```bash
./scripts/validate_container.sh
```

Option docker-compose :
```bash
docker compose -f docker/docker-compose.yml up --build
```

## CI

Le workflow CI est dans `.github/workflows/ci.yml`.

## Data drift

Rapport Evidently : `outputs/reports/evidently/data_drift_train_vs_dataframe_test.html`
