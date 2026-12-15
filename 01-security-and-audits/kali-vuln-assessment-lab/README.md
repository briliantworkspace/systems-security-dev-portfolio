# End-to-End Vulnerability Assessment & Hardening Lab

## 1. Executive Summary
This project documents a full-cycle internal security assessment performed against intentionally vulnerable web applications (**OWASP Juice Shop** and **DVWA**) deployed as isolated Docker containers inside a **Kali Linux** lab environment. The objective was to identify network, cryptographic, application, and host-level weaknesses, correlate attack signatures with server logs, and provide actionable remediation configurations.

---

## 2. Assessment Scope & Methodology
* **Target Assets:** `127.0.0.1:3000` (OWASP Juice Shop) and `127.0.0.1:8080` (DVWA)
* **Testing Environment:** Kali Linux VM + Docker Engine
* **Methodology:**
  1. **Reconnaissance:** Port scanning, service fingerprinting, and HTTP header inspection (`Nmap`, `curl`).
  2. **Traffic Analysis:** Loopback packet capture and credential exposure verification (`Wireshark`).
  3. **Vulnerability Scanning & Triage:** Automated web scanning followed by manual Proof-of-Concept validation (`OWASP ZAP`).
  4. **Blue Team Forensics:** Server access log correlation and Linux privilege audit (`Bash`, `Docker`).

---

## 3. Summary of Findings

| Finding ID | Vulnerability Title | Affected Asset | CVSS v3.1 Score | Severity | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **VULN-01** | SQL Injection on Authentication & Query Inputs | `127.0.0.1:8080` (DVWA) | **9.8** (`AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`) | **Critical** | Documented |
| **VULN-02** | Cleartext Credential Transmission over HTTP | `127.0.0.1:8080` (DVWA) | **7.5** (`AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:N`) | **High** | Remediated (Config) |
| **VULN-03** | Missing HTTP Security Headers & Verbose Banner | `127.0.0.1:3000`, `:8080` | **5.3** (`AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N`) | **Medium** | Remediated (Config) |

---

## 4. Technical Walkthrough & Proof of Concept (PoC)

### VULN-01: SQL Injection (OWASP A03:2021)
* **Observation:** Automated scanning via OWASP ZAP flagged unsanitized input handling on query parameters. Manual testing confirmed that injecting boolean SQL payloads altered database query logic and bypassed intended access controls.
* **Evidence:** See [`screenshots/02_zap_sqli_validation.png`](./screenshots/02_zap_sqli_validation.png).
* **Remediation:** Replace dynamic string concatenation in SQL queries with parameterized queries (Prepared Statements) and enforce strict server-side input validation.

### VULN-02: Cleartext HTTP Authentication (CWE-319)
* **Observation:** Capturing loopback traffic (`lo`) during login revealed that authentication requests are transmitted over unencrypted HTTP (`POST /login.php`), exposing plaintext credentials (`admin` / `password`) to any attacker capable of sniffing network traffic.
* **Evidence:** See [`screenshots/01_wireshark_cleartext.png`](./screenshots/01_wireshark_cleartext.png).
* **Remediation:** Enforce HTTPS using TLS 1.2/1.3 and implement HTTP Strict Transport Security (HSTS). Reference configuration provided in [`remediation/nginx_hardening.conf`](./remediation/nginx_hardening.conf).

### VULN-03: Missing Security Headers & Information Disclosure (CWE-693)
* **Observation:** HTTP response headers lacked `X-Frame-Options`, `X-Content-Type-Options`, and `Content-Security-Policy`, while exposing underlying web server versions.
* **Evidence:** Raw header dump available in [`artifacts/02_http_headers.txt`](./artifacts/02_http_headers.txt).

---

## 5. Blue Team Perspective: Log Correlation & OS Hardening
After executing the vulnerability scans, internal Apache logs inside the target container were inspected (`artifacts/03_apache_access_sample.log`).
* **Detection Indicators:** High-frequency `GET`/`POST` bursts from a single source IP (`172.17.0.1`) accompanied by distinct scanner `User-Agent` strings and URL-encoded SQL payloads (`%27`, `UNION SELECT`).
* **Host Hardening Check:** Audited SUID binaries (`find / -perm -4000 2>/dev/null`) to ensure no non-standard binaries could be abused for local privilege escalation.

---

## 6. How to Reproduce
```bash
# 1. Spin up isolated local targets
docker run -d --name juice-shop -p 127.0.0.1:3000:3000 bkimminich/juice-shop
docker run -d --name dvwa -p 127.0.0.1:8080:80 vulnerables/web-dvwa

# 2. Execute automated reconnaissance script
cd scripts && chmod +x recon_audit.sh && ./recon_audit.sh
```
