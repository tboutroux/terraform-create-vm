# Terraform TP

```sh
terraform plan -out deploy.tfplan
terraform apply "deploy.tfplan"
terraform plan -destroy -out "destroy.tfplan"
terraform apply destroy.tfplan
```