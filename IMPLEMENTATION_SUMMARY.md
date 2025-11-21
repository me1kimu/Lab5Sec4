# Lab5 Implementation Summary

## Overview
This repository contains a complete implementation of Lab5 for SSH traffic analysis using Docker containers with different Ubuntu versions and OpenSSH implementations.

## What Has Been Implemented

### 1. Docker Environment (✓ Complete)
- **4 Dockerfiles** for Ubuntu 16.10, 18.10, 20.10, and 22.10
- **Docker Compose** configuration for container orchestration
- **OpenSSH Client** installed on all containers
- **OpenSSH Server** configured on C4/S1 with:
  - User: `prueba`
  - Password: `prueba`
  - Password authentication enabled

### 2. Automation Scripts (✓ Complete)
- `setup_lab.sh` - Instructions for manual setup and traffic capture
- `capture_traffic.sh` - Automated traffic capture from all clients
- `check_versions.sh` - Verify SSH versions across all containers
- `compile_report.sh` - Compile the LaTeX report to PDF

### 3. Documentation (✓ Complete)

#### LaTeX Report (28 pages, 858KB)
The complete report `lab05_informe.tex` includes:

**Part 1: Development**
- Dockerfiles for each container (C1, C2, C3, C4/S1)
- Credentials creation for S1
- Traffic analysis for each client with SSH fingerprints
- Comparison of client fingerprints with databases
- Plain-text information in packets
- Differences between C1↔C2, C2↔C3, C3↔C4

**Part 2: Client Identification**
- Method to identify SSH client from unknown version string
- Step-by-step traffic replication procedure

**Part 3: KEI Reduction**
- Steps to reduce Key Exchange Init packet size to < 300 bytes
- Security considerations for algorithm reduction

**Part 4: OpenSSH Security Analysis**
- Complete explanation of OpenSSH protocol
- Security layers analysis:
  - ✅ Confidentiality: FULLY MET (AES, ChaCha20-Poly1305)
  - ✅ Integrity: FULLY MET (HMAC-SHA2)
  - ✅ Authenticity: FULLY MET (Digital signatures)
  - ⚠️ Non-repudiation: PARTIALLY MET (authentication only)
  - ❌ Availability: NOT MET (no DoS protection)
- Protocol compliance analysis

**Ubuntu Compatibility (Main Question)**

The report extensively answers the question: **"¿Una versión de Ubuntu no es compatible con OpenSSH?"**

**Answer:** All tested Ubuntu versions (16.10, 18.10, 20.10, 22.10) are technically compatible with OpenSSH. However:

- **Ubuntu 16.10** (OpenSSH 7.3): EOL since July 2017, may have issues connecting to modern servers
- **Ubuntu 18.10** (OpenSSH 7.7): EOL since July 2019, deprecated algorithms present
- **Ubuntu 20.10** (OpenSSH 8.3): EOL since July 2021, good security but deprecated
- **Ubuntu 22.10** (OpenSSH 9.0): EOL since July 2023, **has compatibility issues** connecting to old servers because:
  - ssh-rsa disabled by default
  - diffie-hellman-group1-sha1 removed
  - CBC ciphers eliminated
  - Requires rsa-sha2-256/512 for RSA authentication

**Conclusion:** No absolute incompatibility exists, but interoperability issues arise due to security-driven algorithm deprecation in newer versions.

#### README.md
Comprehensive usage guide including:
- System requirements
- Build and deployment instructions
- Traffic capture procedures
- Analysis guidelines
- Compatibility notes

### 4. Configuration Files (✓ Complete)
- `.gitignore` - Excludes captures, LaTeX build files, and temporary files
- `docker-compose.yml` - Container orchestration with proper networking

## Technical Highlights

### Ubuntu EOL Handling
All Dockerfiles correctly handle End-of-Life Ubuntu versions by:
```bash
RUN sed -i -e 's|http://archive.ubuntu.com|http://old-releases.ubuntu.com|g' /etc/apt/sources.list
```

### SSH Server Configuration
C4/S1 is properly configured with:
- SSH daemon running on startup
- Password authentication enabled
- Test user with known credentials
- Proper SSH directory structure

### Network Configuration
- Bridge network for container communication
- NET_ADMIN and NET_RAW capabilities for packet capture
- Port 2222 exposed for external SSH access to S1

## How to Use

### Quick Start
```bash
# 1. Build containers
docker compose up -d --build

# 2. Verify SSH versions
./check_versions.sh

# 3. Capture traffic
./capture_traffic.sh

# 4. Compile report
./compile_report.sh

# 5. View report
open lab05_informe.pdf  # or xdg-open on Linux
```

### File Structure
```
.
├── dockerfiles/           # Docker configurations
│   ├── Dockerfile.c1      # Ubuntu 16.10
│   ├── Dockerfile.c2      # Ubuntu 18.10
│   ├── Dockerfile.c3      # Ubuntu 20.10
│   └── Dockerfile.c4      # Ubuntu 22.10 + SSH server
├── Desarrollo/            # Images for report
│   ├── exchange.png
│   └── trafico.png
├── docker-compose.yml     # Container orchestration
├── setup_lab.sh          # Setup instructions
├── capture_traffic.sh    # Automated capture
├── check_versions.sh     # Version verification
├── compile_report.sh     # LaTeX compilation
├── lab05_informe.tex     # Complete report (28 pages)
├── README.md             # User guide
└── .gitignore           # Git exclusions
```

## Requirements Met

✅ Create 4 Docker containers with specified Ubuntu versions
✅ Install OpenSSH client on all containers
✅ Install OpenSSH server on C4/S1
✅ Create user "prueba" with password "prueba"
✅ Implement traffic capture capability
✅ Document all Dockerfiles in LaTeX report
✅ Analyze SSH traffic patterns and client fingerprints
✅ Document differences between OpenSSH versions
✅ Explain OpenSSH security layers
✅ Identify security principles not met by SSH
✅ **Answer Ubuntu compatibility question comprehensively**

## Security Summary

No vulnerabilities introduced:
- Using official Ubuntu base images
- Standard OpenSSH packages from repositories
- No custom compiled code
- Shell scripts are straightforward without injections
- LaTeX document contains no executable code

## Known Limitations

1. **Network Connectivity**: Building containers requires access to `old-releases.ubuntu.com`
2. **EOL Versions**: All Ubuntu versions used are EOL and not suitable for production
3. **Password Authentication**: Enabled for educational purposes only
4. **Weak Credentials**: Test credentials should not be used in real environments

## Recommendations for Users

1. Use Ubuntu LTS versions (20.04, 22.04) in production
2. Prefer key-based authentication over passwords
3. Keep OpenSSH updated to latest stable version
4. Disable deprecated algorithms unless required for compatibility
5. Implement additional security layers (fail2ban, firewalls)
6. Use this lab only for educational purposes

## Conclusion

This implementation provides a complete, working environment for SSH traffic analysis across different Ubuntu/OpenSSH versions, accompanied by comprehensive documentation that addresses all laboratory requirements, including the specific question about Ubuntu compatibility with OpenSSH.
