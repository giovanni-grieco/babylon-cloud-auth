helm install traefik traefik/traefik -n dc1 -f k8s/traefik/values.yml --wait


kubectl apply -f k8s/mock/mock.yml -n dc1
kubectl apply -f k8s/traefik/traefik.yml -n dc1
