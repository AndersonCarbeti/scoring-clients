# Checklist soutenance — Projet 7 (Pret a depenser)

## API
- OK: endpoints exposes: /health, /model-info, /predict, /predict-batch, /predict-by-id/{client_id}
- Fichiers: /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/api/app/main.py
- Exemples JSON: /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/api/sample_predict.json
- Exemples JSON: /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/api/sample_batch.json
- Colonnes d'entree: /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/api/data/input_columns.json
- Seuil final: /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/api/data/threshold.json
- Commandes test:
  curl -s http://localhost:8000/health
  curl -s http://localhost:8000/model-info
  curl -s http://localhost:8000/predict -H 'Content-Type: application/json' -d @sample_predict.json
  curl -s http://localhost:8000/predict-batch -H 'Content-Type: application/json' -d @sample_batch.json
  curl -s http://localhost:8000/predict-by-id/100001

## Notebook et modele
- Notebook principal: /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/Carbeti_Anderson_Projet7_Modele_Scoring_Credit_HomeCredit.ipynb
- Metriques a verifier dans le resume: AUC, accuracy, score metier (FN/FP), SHAP global et local, seuil optimal

## MLflow
- Registry local: /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/mlruns/models/home_credit_default_model/meta.yaml
- Alias champion: verify "champion" dans meta.yaml
- Modele exporte: /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/artifacts/model_champion

## Data drift
- Rapport Evidently: /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/outputs/reports/evidently/data_drift_train_vs_dataframe_test.html

## Tests
- Unit tests: pytest -q dans /Users/andersoncarbeti/Projet_7_final/Projet_7_final_final/api
- Integration tests: RUN_INTEGRATION=1 python -m pytest -q -m integration

## CI/CD et Docker
- A faire: ajouter .github/workflows et Dockerfile

## Slides
- A faire: slides 20-25 min avec sections: problematique, donnees, modele, seuil, MLOps, API, drift, Q&A
