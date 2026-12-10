#!/bin/bash

[ -f "$1" ] || { echo "Usage: $0 <fichier_log>"; exit 1; }).

cat << 'EOF'
+----------------------------------+
|        TOP 5 IP ADDRESSES        |
+----------------------------------+
EOF
IP=$(awk '{print $1}' "$1" | sort | uniq -c | sort -nr | head -n 5)
echo "$IP"
cat << 'EOF'
+----------------------------------+
|    TOP 5 MOST REQUESTED PATHS    |
+----------------------------------+
EOF
PATHS=$(awk '{print $7}' "$1" | sort | uniq -c | sort -nr | head -n 5)
echo "$PATHS"
cat << 'EOF'
+----------------------------------+
|    TOP 5 RESPONSE STATUS CODE    |
+----------------------------------+
EOF

STATUS=$(awk '{print $9}' "$1" | sort | uniq -c | sort -nr | head -n 5)
echo "$STATUS"

cat << 'EOF'
+----------------------------------+
|         TOP 5 USER AGENTS        |
+----------------------------------+
EOF
USER=$(awk -F '"' '{print $6}' "$1" | sort | uniq -c | sort -nr | head -n 5)
echo "$USER"