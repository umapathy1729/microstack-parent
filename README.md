# MicroStack — Parent Repo

This repo orchestrates 5 independent service repos for the MicroStack project.
It does not contain application code itself — only the scripts and configs
needed to bring all services together (cloning, Docker Compose, Kubernetes manifests).

## Services (separate repos)

| Service | Repo | Port |
|---------|------|------|
| API Gateway | `microstack-api-gateway` | 3000 |
| User Service | `microstack-user-service` | 3001 |
| Product Service | `microstack-product-service` | 3002 |
| Notification Service | `microstack-notification-service` | 3003 |
| Frontend | `microstack-frontend` | 80 |

## First-time setup

```bash
git clone https://github.com/umapathy1729/microstack-parent.git
cd microstack-parent
chmod +x clone.sh
./clone.sh
```

This clones all 5 service repos as sibling folders next to this README.

## Folder structure after cloning

```
microstack-parent/
├── clone.sh
├── docker-compose.yml
├── README.md
├── k8s/
│   ├── api-gateway-deployment.yaml
│   ├── user-service-deployment.yaml
│   ├── product-service-deployment.yaml
│   ├── notification-service-deployment.yaml
│   └── frontend-deployment.yaml
├── microstack-api-gateway/
├── microstack-user-service/
├── microstack-product-service/
├── microstack-notification-service/
└── microstack-frontend/
```

## Run locally with Docker Compose

```bash
docker compose up --build
```

## Deploy to Kubernetes

```bash
kubectl apply -f k8s/
```
