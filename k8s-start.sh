helm install traefik traefik/traefik -n realm -f k8s/traefik/values.yaml --wait

kubectl apply -f k8s/example.yml