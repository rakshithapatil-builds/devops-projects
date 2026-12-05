Goal
Check if website is UP every 2 minutes, log it, alert if DOWN.

Files
healthcheck.sh - Main script
health.log - Log file (auto-created)
How to run
```bash
chmod +x healthcheck.sh
./healthcheck.sh
cat health.log
```
Cron Setup (Run every 2 min)
```bash
crontab -e
# Add this line:
*/2 * * * * /home/rakshitha_patil/devops-projects/project-04-healthcheck/healthcheck.sh
crontab -l
```
How it works
curl -w "%{http_code}" gets status code
If 200 -> Log "OK - UP"
If not 200 -> Log "ALERT - DOWN" + Send email alert
Test DOWN case
```bash
sudo systemctl stop nginx
./healthcheck.sh
# Should show ALERT
sudo systemctl start nginx
```
