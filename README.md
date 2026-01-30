# ECF DevOps - Lucas JOUAN

Ce dépôt contient les livrables pour l'ECF Administrateur Système DevOps.

## AT1 - Infra Cloud (AWS)
- Kubernetes managé (EKS) : `at1-infra/eks/`
- Serverless (Lambda) : `at1-infra/lambda/`

## AT2 - Déploiement en continu
- Backend Spring Boot + Docker + déploiement K8s : `at2-cicd/`
- Frontend Angular : `at2-cicd/angular/` (instructions + script + CircleCI)

## AT3 - Supervision
- Elasticsearch + Kibana + Fluent Bit : `at3-observability/`

> ⚠️ Ne jamais versionner de secrets (AWS keys, tokens, etc.).
