#!/bin/bash
set -e
PROJECT="/mnt/d/CodeAlpha/CodeAlpha_NetworkIDS"
EVIDENCE="$PROJECT/evidence"
mkdir -p "$EVIDENCE"
sudo systemctl status suricata --no-pager > "$EVIDENCE/service_status.txt"
sudo suricatasc -c ruleset-stats > "$EVIDENCE/ruleset_stats.txt"
sudo tail -n 50 /var/log/suricata/fast.log > "$EVIDENCE/detection_alerts.txt"
sudo tail -n 50 /var/log/suricata/stats.log > "$EVIDENCE/traffic_statistics.txt"
sudo suricata -T -c /etc/suricata/suricata.yaml > "$EVIDENCE/config_validation.txt" 2>&1
sudo cp /var/log/suricata/suricata.log "$EVIDENCE/suricata.log"
sudo chown -R "$USER:$USER" "$EVIDENCE"
echo "Evidence collection completed successfully."
