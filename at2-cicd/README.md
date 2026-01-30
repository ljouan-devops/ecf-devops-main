# AT2 - Déploiement en continu (CI/CD)

Ce dossier contient :
- `springboot/` : application Spring Boot Hello World + Dockerfile
- `k8s/` : manifests Kubernetes (Deployment/Service)
- `scripts/backend_build_test_deploy.sh` : build/test + build/push image + deploy sur K8s

## Exécution du script backend (exemple)
```bash
chmod +x scripts/backend_build_test_deploy.sh
export IMAGE=ghcr.io/ljouan-devops/hello-spring
export TAG=latest
./scripts/backend_build_test_deploy.sh
```

## Angular
Le projet Angular est à générer via Angular CLI (voir `angular/README.md`).
