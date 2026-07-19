# Node‑RED on Railway (Port 8080)

This repository contains a Docker‑based Node‑RED setup that runs on Railway using the default Node‑RED port 8080. Railway automatically detects the exposed port and routes your public domain to it.

Node‑RED becomes available at the public Railway URL shown under:

Settings → Networking → Public Networking

Example:

node-red-railway-production-12e2.up.railway.app

Open this URL in your browser to access the Node‑RED editor.

## Files

- Dockerfile  
  Builds Node‑RED with additional nodes and exposes port 8080.

- package.json  
  Minimal Node‑RED dependency file.

- flows.json  
  Starter flow file. Node‑RED will update this automatically.

- README.md  
  Project documentation.

## Dockerfile

This project uses a simple Dockerfile that installs extra Node‑RED nodes and exposes port 8080:

FROM nodered/node-red:latest

RUN npm install \
    node-red-contrib-telegrambot \
    @flowfuse/node-red-dashboard \
    --unsafe-perm

EXPOSE 8080

CMD ["npm", "start", "--", "--userDir", "/data"]

Railway detects the exposed port and routes traffic to it automatically.

## Deployment

1. Push this repository to GitHub.  
2. In Railway, create a new project and select Deploy from GitHub.  
3. Railway builds the Dockerfile and starts Node‑RED.  
4. When the service shows Running, open the public domain shown in Networking.  
5. Node‑RED will load at port 8080.

## Dashboard

The Node‑RED dashboard is available at:

<your-domain>/ui

Example:

node-red-railway-production-12e2.up.railway.app/ui

## Versioning

To create a new version of this project:

- Duplicate the GitHub repository  
- Or create a new branch (e.g., v2)  
- Railway will deploy whichever repo or branch you connect
