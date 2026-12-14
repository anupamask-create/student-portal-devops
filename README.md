# Student Portal — DevOps Workshop

A tiny static web application for Git, GitHub Actions and Docker.

## Prerequisites
Git, GitHub account, Docker Desktop (or Docker Engine), code editor, internet access.

## Run with Docker
From this folder:
```bash
docker build -t student-portal:1.0 .
docker run --name student-portal -d -p 8080:80 student-portal:1.0
```
Open http://localhost:8080

Stop and remove:
```bash
docker stop student-portal
docker rm student-portal
```

## Git workflow
```bash
git status
git add .
git commit -m "Update student portal"
git push
```

## Observe CI
Open the repository on GitHub → Actions → latest Student Portal CI run. Expand the steps to inspect logs.

The workflow validates required files and builds an image on a GitHub-hosted runner. It does NOT push the image to a registry or deploy to a public cloud. Local deployment is performed separately using Docker on the participant's laptop.

## Challenge
Change the welcome message, commit and push, confirm the Actions run succeeds, then rebuild and run the app locally.

## Troubleshooting
- Docker daemon unavailable: start Docker Desktop.
- Port 8080 busy: use `-p 8081:80` and visit http://localhost:8081.
- Container name exists: `docker rm -f student-portal`.
- Git identity: `git config --global user.name "Your Name"` and `git config --global user.email "you@example.com"`.
- Push authentication: use GitHub browser sign-in / credential manager. Never share passwords or tokens.
