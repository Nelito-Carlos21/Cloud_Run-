# Cloud Run - Build & Deploy Example (with CPU & Memory configuration)

This repository contains a minimal Flask app and files to build and deploy it to **Google Cloud Run**.
The goal: demonstrate how to configure CPU and memory for a Cloud Run service and provide a Cloud Build pipeline.

## Included files
- `app.py` - Minimal Flask application that returns a JSON response.
- `requirements.txt` - Python dependencies.
- `Dockerfile` - Container image definition using Python 3.11 slim and Gunicorn.
- `cloudbuild.yaml` - Cloud Build config that builds the image, pushes to Container Registry, and deploys to Cloud Run using substitutions for CPU and memory.
- `deploy.sh` - Helper script that uses `gcloud` to build and deploy.
- `README.md` - This file.

## Quick local test
1. Create a virtual environment and install dependencies:
   ```bash
   python -m venv venv
   source venv/bin/activate
   pip install -r requirements.txt
   python app.py
   ```
   Then visit http://localhost:8080

## Deploy using Cloud Build (recommended)
1. Enable required APIs:
   ```bash
   gcloud services enable cloudbuild.googleapis.com run.googleapis.com containerregistry.googleapis.com
   ```
2. Submit a build with substitutions for CPU and MEMORY if you want custom values:
   ```bash
   gcloud builds submit --config cloudbuild.yaml --substitutions=_REGION=us-central1,_MEMORY=1024Mi,_CPU=2
   ```
   This will build the container and deploy to Cloud Run with 2 CPU and 1024Mi memory.

## Deploy using gcloud (deploy.sh)
Make the script executable:
```bash
chmod +x deploy.sh
./deploy.sh YOUR_PROJECT_ID cloudrun-sample us-central1 1 512Mi
```
Replace arguments as needed.

## Notes on Cloud Run CPU & Memory
- Cloud Run supports CPU and memory configurations; valid CPU values include fractional CPU for some tiers and whole numbers for others (e.g., 1, 2) depending on your runtime. Use `gcloud run deploy --cpu` and `--memory` to set them.
- If you need CPU during request processing only (the container is idle between requests), consider `--no-cpu-throttling` or configuring concurrency. For background or compute-heavy tasks consider Cloud Run jobs or using Cloud Run with always-on instances (not always available on all tiers).

## Push to GitHub and connect to Cloud Build trigger
1. Initialize git and push to GitHub:
   ```bash
   git init
   git add .
   git commit -m "Initial Cloud Run sample with CPU/memory config"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
   git push -u origin main
   ```
2. In Cloud Console -> Cloud Build -> Triggers create a trigger that watches your GitHub repo and runs `cloudbuild.yaml` on push.

## Troubleshooting
- Make sure your gcloud CLI is authenticated: `gcloud auth login` and `gcloud config set project YOUR_PROJECT_ID`.
- Ensure billing is enabled and required APIs are enabled.
- If you get permission errors, you may need roles: `roles/run.admin`, `roles/cloudbuild.builds.editor`, `roles/storage.admin` (or equivalent granular roles).

## License
MIT
