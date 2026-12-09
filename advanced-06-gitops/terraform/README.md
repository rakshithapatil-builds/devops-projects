# Advanced 06 - GitOps: Terraform for EKS + Helm

## Idea
Advanced 05 used eksctl (manual command).
Advanced 06 uses Terraform (code in GitHub) + GitHub Actions (auto apply).
Git is source of truth = GitOps.

## Flow
Push to main -> GitHub Actions -> terraform plan -> terraform apply -> EKS created -> helm upgrade my-app

## Commands (DO NOT run apply unless you want to pay for EKS again)
terraform init
terraform plan
terraform apply  # Creates EKS, costs ~$0.10/hour, delete same day with terraform destroy
terraform destroy # Deletes everything
