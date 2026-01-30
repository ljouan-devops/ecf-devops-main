# AT1 - Kubernetes managé (AWS EKS)

## Prérequis
- AWS CLI configuré (`aws configure`)
- Terraform >= 1.5
- kubectl + awscli + (optionnel) eksctl

## Déploiement
```bash
terraform init
terraform plan
terraform apply -auto-approve
```

## Récupérer le kubeconfig
Remplacer `<REGION>` et `<CLUSTER_NAME>` par vos valeurs (outputs Terraform).
```bash
aws eks update-kubeconfig --region <REGION> --name <CLUSTER_NAME>
kubectl get nodes
kubectl get pods -A
```

## Nettoyage
```bash
terraform destroy -auto-approve
```
