# CodeAlpha Project 03 - Network Intrusion Detection System (NIDS)

## 1. Project Overview
This project implements a Network Intrusion Detection System using Suricata 8.0.3 on Ubuntu through Windows Subsystem for Linux 2 (WSL2). The system monitors traffic visible on the WSL2 virtual network interface and generates alerts when network activity matches configured detection signatures.

## 2. Objectives
- Understand network intrusion detection.
- Install and configure Suricata.
- Monitor network traffic.
- Use community detection signatures.
- Create and test a custom detection rule.
- Collect evidence of IDS operation.

## 3. Technologies Used
- Suricata 8.0.3
- Ubuntu Linux on WSL2
- Emerging Threats Open ruleset
- TCP/IP and HTTP
- Bash scripting

## 4. System Configuration
Suricata was installed on Ubuntu running through WSL2. The monitored interface was eth0. The configuration file used was /etc/suricata/suricata.yaml.

## 5. Detection Rules
The Emerging Threats Open ruleset was downloaded using suricata-update. The active ruleset contained 53,730 loaded rules, with zero failed and zero skipped rules at the time of verification.

A custom HTTP detection rule was added:

```suricata
alert http any any -> any any (msg:"LOCAL TEST - HTTP traffic detected"; flow:established,to_server; http.method; content:"GET"; sid:1000001; rev:1;)
```

## 6. Configuration Validation
The configuration was tested using:

```bash
sudo suricata -T -c /etc/suricata/suricata.yaml
```


The configuration loaded successfully.
## 7. Testing and Results
HTTP test traffic was generated using:

```bash
curl -v http://testmyids.com
```


The custom detection rule successfully generated the alert:

LOCAL TEST - HTTP traffic detected

A community signature also matched content in the HTTP response:

GPL ATTACK_RESPONSE id check returned root

This second alert indicates a signature match in the test server response. It does not establish that the local computer was compromised or that the server was malicious.
## 8. Evidence Collection
The evidence directory contains:
- service_status.txt - Suricata service status.
- ruleset_stats.txt - Loaded rules statistics.
- detection_alerts.txt - Recent detection alerts.
- traffic_statistics.txt - Traffic statistics.
- config_validation.txt - Configuration validation output.
- suricata.log - Suricata operational log.
The script scripts/collect_evidence.sh automates evidence collection.
## 9. Limitations
This implementation monitors traffic visible through the WSL2 virtual network interface. WSL2 networking may not expose every packet from the Windows host Wi-Fi adapter. Therefore, this project demonstrates IDS operation within the available virtual network environment and should not be described as complete monitoring of all Windows network traffic.
## 10. Conclusion
The project demonstrates the installation and configuration of Suricata, the use of community detection rules, custom HTTP signature creation, traffic testing, alert generation, and automated evidence collection. The successful custom alert confirms that the configured detection rule worked in the test environment.
## 11. Ethical Use
This system should be used only on networks and devices for which monitoring permission has been granted. Test traffic should be generated in controlled and authorized environments.
