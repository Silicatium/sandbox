#!/bin/bash
cd "$(dirname "$0")"

docker build frontend -t silicatium/sandbox-frontend:latest
docker build backend -t silicatium/sandbox-backend:latest

docker push silicatium/sandbox-frontend:latest
docker push silicatium/sandbox-backend:latest