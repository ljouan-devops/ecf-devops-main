# AT3 - Supervision : Elasticsearch + Kibana sur Kubernetes

Objectif :
1) Déployer Elasticsearch sur le cluster Kubernetes
2) Déployer Kibana et le connecter à Elasticsearch
3) Envoyer les logs K8s vers Elasticsearch (Fluent Bit)
4) Montrer des exemples de requêtes dans Kibana (KQL)

## Déploiement (Helm)
Prérequis :
- cluster EKS opérationnel + kubeconfig
- helm installé

```bash
kubectl create namespace observability || true

# Ajout des repos Helm
helm repo add elastic https://helm.elastic.co
helm repo add fluent https://fluent.github.io/helm-charts
helm repo update

# Elasticsearch
helm upgrade --install elasticsearch elastic/elasticsearch \
  -n observability -f helm/elasticsearch-values.yaml

# Kibana
helm upgrade --install kibana elastic/kibana \
  -n observability -f helm/kibana-values.yaml

# Fluent Bit -> envoi des logs vers Elasticsearch
helm upgrade --install fluent-bit fluent/fluent-bit \
  -n observability -f helm/fluent-bit-values.yaml
```

## Accès Kibana (port-forward)
```bash
kubectl -n observability port-forward svc/kibana-kibana 5601:5601
# http://localhost:5601
```

## Preuves / Vérifications
```bash
kubectl -n observability get pods
kubectl -n observability get svc
```

Voir `kibana-queries/queries.md` pour les requêtes KQL à inclure en capture dans le rendu ECF.
