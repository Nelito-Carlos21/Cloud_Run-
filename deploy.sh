#!/bin/bash
# Simple helper script to build and deploy the service to Cloud Run using gcloud.
# Usage: ./deploy.sh PROJECT_ID SERVICE_NAME REGION CPU MEMORY
# Example: ./deploy.sh my-project cloudrun-sample us-central1 1 512Mi

set -euo pipefail
PROJECT_ID=${1:-YOUR_PROJECT_ID}
SERVICE=${2:-cloudrun-sample}
REGION=${3:-us-central1}
CPU=${4:-1}
MEMORY=${5:-512Mi}

echo "Building container image..."
gcloud builds submit --project "$PROJECT_ID" --tag gcr.io/${PROJECT_ID}/${SERVICE}:latest .

echo "Deploying to Cloud Run..."
gcloud run deploy "$SERVICE"           --project "$PROJECT_ID"           --image gcr.io/${PROJECT_ID}/${SERVICE}:latest           --region "$REGION"           --platform managed           --allow-unauthenticated           --cpu "$CPU"           --memory "$MEMORY"           --port 8080

echo "Deployment finished."
