# Systems, Security & Development Portfolio

Welcome to my engineering portfolio. This repository showcases hands-on labs, security assessments, cloud infrastructure deployments, and full-stack software prototypes—demonstrating an end-to-end approach to **building functional applications, deploying resilient systems, and securing them against real-world threats.**

```mermaid
flowchart LR
    Dev["<b>Software Engineering</b><br/>Web Apps • RBAC • SQL"]
    Sys["<b>Systems & Cloud</b><br/>Docker • Nginx • Linux"]
    Sec["<b>Security & Audits</b><br/>Vuln Assessment • WAF • Hardening"]
    AI["<b>AI & Automation</b><br/>LLM Workflows • Python"]

    Dev --> Sys --> Sec
    AI -.-> Dev
    AI -.-> Sec
```

---

## Project Index

| Domain | Project / Lab | Tech Stack | Core Focus | Status |
| :--- | :--- | :--- | :--- | :--- |
| **Security** | [End-to-End Vulnerability Assessment Lab](./01-security-and-audits/kali-vuln-assessment-lab) | Kali Linux, Nmap, Wireshark, OWASP ZAP, OpenSSL | Network recon, PCAP analysis, CVSS scoring & Linux hardening | In Progress |
| **Security** | [WAF Telemetry & Rate-Limiting Simulator](./01-security-and-audits/waf-rate-limit-simulator) | Python, Streamlit | Brute-force mitigation modeling & latency telemetry | Planned |
| **Security** | [Application Threat Modeling & DFD](./01-security-and-audits/app-threat-modeling) | OWASP Threat Dragon, STRIDE | Attack surface mapping, trust boundaries & security controls | Planned |
| **Systems** | [Horizontal Scaling & Load Balancing](./02-systems-and-cloud/docker-nginx-load-balancing) | Docker, Docker Compose, Nginx | Multi-container orchestration, reverse proxy & fault tolerance | Planned |
| **Systems** | [Automated Linux Backup & IaaS Lab](./02-systems-and-cloud/automated-linux-backup) | Ubuntu, Bash, Cron, Rsync | Automated backup pipelines & cloud infrastructure sizing | Planned |
| **Systems** | [Distributed Leader Election Simulation](./02-systems-and-cloud/distributed-leader-election) | Python, TCP Sockets, Multithreading | Node communication, consensus & fault recovery | Planned |
| **Dev** | [RBAC Admin Dashboard & SQL Optimization](./03-software-development/rbac-admin-dashboard) | SQL, Backend API, Web UI | Role-Based Access Control, pagination & query indexing | Planned |
| **Dev** | [Responsive Service Booking Web App](./03-software-development/service-booking-webapp) | HTML, CSS, JavaScript | Mobile-first UI/UX design & booking workflow prototype | Planned |
| **AI** | [Automated IP Geolocator in Langflow](https://github.com/MasBrilii/ip-geolocator-langflow) | Langflow, Python, LLM | Agentic tool execution & automated network lookup | Completed |

---

## Core Technical Competencies

* **Defensive Security & Auditing:** Vulnerability scanning, false-positive triage, packet inspection (PCAP), log forensics, TLS/SSL configuration auditing, and OS hardening.
* **Systems & Cloud Infrastructure:** Linux administration, containerization with Docker, reverse proxying, automated backup workflows, and distributed systems fundamentals.
* **Software Engineering:** Relational database design, Role-Based Access Control (RBAC), RESTful API integration, and clean responsive interfaces.
