# AT1 - Serverless (AWS Lambda)

## Prérequis
- AWS CLI configuré (`aws configure`)
- Terraform >= 1.5
- Droits AWS pour créer IAM + Lambda

## Déploiement
```bash
terraform init
terraform plan
terraform apply -auto-approve
```

## Test rapide
- Ouvrir l'URL `lambda_function_url` affichée en sortie Terraform (retourne un JSON)

## Nettoyage
```bash
terraform destroy -auto-approve
```
