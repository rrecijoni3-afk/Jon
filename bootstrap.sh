#!/usr/bin/env bash
set -e

echo "=========================================="
echo "1. Ekzekutimi i Ansible per Mjedisin"
echo "=========================================="
ansible-playbook ansible/playbook.yml

echo "=========================================="
echo "2. Provizionimi me Terraform"
echo "=========================================="
cd terraform
terraform init
terraform apply -auto-approve
cd ..

echo "=========================================="
echo "3. Deploying Helm Charts & Monitoring Stack"
echo "=========================================="
kubectl apply -f k8s/namespaces.yaml
kubectl apply -f k8s/monitoring.yaml
helm install devops-release ./helm/devops-app -n dev || helm upgrade devops-release ./helm/devops-app -n dev

echo "=========================================="
echo " Platforma u startua me sukses!"
echo " Grafana: http://localhost:3000"
echo " Jenkins: http://localhost:8080"
echo "=========================================="
