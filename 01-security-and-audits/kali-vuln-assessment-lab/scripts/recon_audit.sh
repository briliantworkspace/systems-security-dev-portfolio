#!/usr/bin/env bash
# Automated Local Target Reconnaissance & Header Audit Script

TARGET="127.0.0.1"
ARTIFACT_DIR="../artifacts"
mkdir -p "$ARTIFACT_DIR"

echo "[*] Starting service and version enumeration on $TARGET..."
nmap -sC -sV -p 3000,8080 -oN "$ARTIFACT_DIR/01_nmap_scan.txt" "$TARGET"

echo "[*] Auditing HTTP security headers..."
{
  echo "=== DVWA (Port 8080) Headers ==="
  curl -s -I "http://$TARGET:8080"
  echo -e "\n=== OWASP Juice Shop (Port 3000) Headers ==="
  curl -s -I "http://$TARGET:3000"
} > "$ARTIFACT_DIR/02_http_headers.txt"

echo "[+] Audit complete. Artifacts saved in $ARTIFACT_DIR/"
