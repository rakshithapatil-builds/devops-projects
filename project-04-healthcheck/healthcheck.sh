#!/bin/bash
URL="http://localhost"
LOGFILE="$HOME/devops-projects/project-04-healthcheck/health.log"

STATUS=$(curl -s -o /dev/null -w "%{http_code}" $URL)

DATE=$(date "+%Y-%m-%d %H:%M:%S")

if [ "$STATUS" == "200" ]; then
  echo "[$DATE] OK - $URL is UP - Status $STATUS" | tee -a $LOGFILE
else
  echo "[$DATE] ALERT - $URL is DOWN - Status $STATUS" | tee -a $LOGFILE
  echo "ALERT: Website is down!" | mail -s "Website Down Alert" rakshitha@example.com || echo "Mail not configured, alert printed in log"
fi
