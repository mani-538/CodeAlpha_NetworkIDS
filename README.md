# CodeAlpha Project 03 - Network Intrusion Detection System

## Project Overview
This project implements a Network Intrusion Detection System (NIDS) using Suricata 8.0.3 on Ubuntu through Windows Subsystem for Linux (WSL2). It analyzes traffic visible on the WSL2 virtual network interface and generates alerts when detection signatures match.

## Objectives
- Install and configure Suricata.
- Monitor network traffic on the WSL2 interface.
- Load community detection rules.
- Create a custom HTTP detection signature.
- Generate controlled test traffic.
- Verify alerts and collect evidence.

## Technologies Used
- Suricata 8.0.3
- Ubuntu Linux
- Windows 11 and WSL2
- Emerging Threats Open Rules
- TCP and HTTP
- Custom Suricata rules

## Project Structure
```text
CodeAlpha_NetworkIDS/
├── README.md
├── rules/
│   └── local.rules
├── evidence/
├── docs/
└── scripts/
```

## Implementation

### 1. Installation
Installed Suricata on Ubuntu and configured it to monitor the WSL2 network interface `eth0`.

### 2. Community Rules
Updated community rules using `sudo suricata-update`.

### 3. Custom Detection Rule
Created a custom signature to detect HTTP GET requests:

```text
alert http any any -> any any (msg:"LOCAL TEST - HTTP traffic detected"; flow:established,to_server; http.method; content:"GET"; sid:1000001; rev:1;)
```

The rule is stored in `rules/local.rules`.

### 4. Configuration Validation
Validated the configuration using `sudo suricata -T -c /etc/suricata/suricata.yaml`. Validation completed successfully.

### 5. Controlled Detection Test
Generated HTTP traffic using `curl -v http://testmyids.com`. Suricata successfully detected the HTTP GET request using the custom rule.

## Test Results
- Detection rules loaded: 53,730
- Failed rules: 0
- Skipped rules: 0
- Custom HTTP detection: Successful
- Configuration validation: Successful

A community signature also matched the HTTP response. This match does not establish that the system was compromised.

## Evidence
The `evidence/` directory contains service status, ruleset statistics, detection alerts, traffic statistics, configuration validation output, and the Suricata application log.

## Limitations
- Suricata runs inside Ubuntu under WSL2.
- Monitoring is performed on the WSL2 virtual interface `eth0`.
- This setup does not guarantee visibility into all Windows host traffic or every Wi-Fi packet.
- Testing was performed using controlled HTTP traffic.
- This project demonstrates signature-based detection, not complete enterprise network protection.

## Ethical Use
This project is intended for educational purposes and authorized network monitoring only. Monitor only systems and networks for which permission has been granted.

## Conclusion
Successfully installed and configured Suricata, loaded community rules, created a custom HTTP detection signature, and verified alert generation through controlled testing.
