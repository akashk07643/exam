# Exam app — Private Docker Hub workflow

Ye repo ek minimal Python app aur sample CI workflow contain karta hai jo image build karke Docker Hub par push karega (private repository ke liye). Main steps:

1. Create a private repository on Docker Hub (e.g., `exam-app`).
2. Create an access token in Docker Hub (Account Settings → Security → New Access Token).
3. In your GitHub repository settings > Secrets, add `DOCKERHUB_USERNAME` and `DOCKERHUB_TOKEN` (token value).
4. Push to the `main` branch — GitHub Actions will build and push image tags.

Files added:
- `Dockerfile` — builds the app image
- `app.py` — minimal Flask app
- `requirements.txt` — Python deps
- `.github/workflows/docker-push.yml` — CI workflow
- `.dockerignore`

Local build & push (developer):
```bash
docker build -t <dockerhub-username>/exam-app:1.0.0 .
echo "$DOCKERHUB_TOKEN" | docker login -u <dockerhub-username> --password-stdin
docker push <dockerhub-username>/exam-app:1.0.0
```

Run the image locally:
```bash
docker run -p 8080:8080 <dockerhub-username>/exam-app:1.0.0
```

Kubernetes pull secret example:
```bash
kubectl create secret docker-registry regcred \
  --docker-server=https://index.docker.io/v1/ \
  --docker-username=<dockerhub-username> \
  --docker-password='<DOCKERHUB_TOKEN>' \
  --docker-email=you@example.com
```

Security notes:
- Use Docker Hub access tokens (not your account password) and store them in GitHub Secrets or a secrets manager.
- Give CI token `write` access and runtime/servers only `read` access when possible.
- Rotate tokens regularly.
