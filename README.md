# EKS VPC Cluster Deployment
Проєкт розгортає мережу VPC та EKS кластер з двома групами вузлів (CPU та GPU).
## Як використовувати
1. Перейдіть в `vpc/` та виконайте `terraform apply`.
2. Перейдіть в `eks/` та виконайте `terraform apply`.
3. Налаштуйте доступ: `aws eks --region eu-central-1 update-kubeconfig --name mlops-eks`.