#!/bin/bash
# Установка ingress-nginx со статическим IP из .env.
set -euo pipefail

cd "$(dirname "$0")"
source .env

helm upgrade --install ingress-nginx ingress-nginx \
  --repo https://kubernetes.github.io/ingress-nginx \
  -n ingress-nginx --create-namespace \
  --set controller.service.loadBalancerIP="${STATIC_IP}" \
  --wait

kubectl get svc -n ingress-nginx