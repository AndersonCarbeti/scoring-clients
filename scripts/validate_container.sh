#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

IMAGE="pret-a-depenser-api"
CONTAINER="pret-a-depenser-api-check"
BASE_URL="http://localhost:8000"
LOG_DIR="$ROOT/outputs/reports/container-validation"
LOG_FILE="$LOG_DIR/container.log"
mkdir -p "$LOG_DIR"

cleanup() {
  docker rm -f "$CONTAINER" >/dev/null 2>&1 || true
}
trap cleanup EXIT

cleanup

echo "[1/5] Build image (--no-cache)"
docker build --no-cache -f docker/Dockerfile -t "$IMAGE" .

echo "[2/5] Run container"
docker run -d --name "$CONTAINER" -p 8000:8000 "$IMAGE" >/dev/null

# Wait until health endpoint is reachable
for _ in $(seq 1 30); do
  if curl -sSf "$BASE_URL/health" >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

echo "[3/5] Validate endpoints"
check_endpoint() {
  local name="$1"
  local url="$2"
  local method="${3:-GET}"
  local payload_file="${4:-}"

  local http_code
  local body

  if [[ "$method" == "POST" ]]; then
    body=$(curl -sS -w "\n%{http_code}" -X POST "$url" -H 'Content-Type: application/json' -d @"$payload_file")
  else
    body=$(curl -sS -w "\n%{http_code}" "$url")
  fi

  http_code=$(printf '%s' "$body" | tail -n 1)
  body=$(printf '%s' "$body" | sed '$d')

  printf '\n[%s] HTTP %s\n%s\n' "$name" "$http_code" "$body"

  if [[ "$http_code" != "200" ]]; then
    return 1
  fi

  if printf '%s' "$body" | grep -q '"detail":"Internal prediction error"'; then
    return 1
  fi

  return 0
}

FAIL=0
check_endpoint "health" "$BASE_URL/health" || FAIL=1
check_endpoint "model-info" "$BASE_URL/model-info" || FAIL=1
check_endpoint "predict" "$BASE_URL/predict" POST "$ROOT/api/sample_predict.json" || FAIL=1
check_endpoint "predict-batch" "$BASE_URL/predict-batch" POST "$ROOT/api/sample_batch.json" || FAIL=1
check_endpoint "predict-by-id" "$BASE_URL/predict-by-id/100001" || FAIL=1

if [[ "$FAIL" -ne 0 ]]; then
  echo "[4/5] Validation FAILED. Capturing full container logs -> $LOG_FILE"
  docker logs "$CONTAINER" > "$LOG_FILE" 2>&1 || true
  echo "----- LOG TAIL (last 120 lines) -----"
  tail -n 120 "$LOG_FILE" || true
  echo "[5/5] Result: FAILED"
  exit 1
fi

echo "[4/5] Validation PASSED"
docker logs "$CONTAINER" > "$LOG_FILE" 2>&1 || true
echo "[5/5] Logs saved to $LOG_FILE"
