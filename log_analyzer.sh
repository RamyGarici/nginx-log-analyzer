#!/bin/bash
IP=$(awk '{print $1}' log.txt | sort | uniq -c | sort -nr | head -n 5)
echo "$IP"