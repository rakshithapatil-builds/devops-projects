# Project 03 - Nginx Reverse Proxy Lab

## Goal
App runs on 8000, Nginx runs on 80 and forwards to app. User never sees 8000.

## Architecture
User -> Nginx:80 -> proxy_pass -> App:8000
## Files
- `app.py` - Python backend app on port 8000
- Nginx config: `/etc/nginx/sites-available/myapp`

## How to run
```bash
# 1. Run backend app in background
nohup python3 app.py > app.log 2>&1 &

# 2. Check app directly
curl http://127.0.0.1:8000

# 3. Create Nginx config
sudo tee /etc/nginx/sites-available/myapp << 'NGINX'
server {
    listen 80;
    server_name localhost;
    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
NGINX

# 4. Enable + Reload
sudo ln -sf /etc/nginx/sites-available/myapp /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl reload nginx

# 5. Check via Nginx
curl http://localhost
