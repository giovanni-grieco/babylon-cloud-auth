helm install traefik traefik/traefik -n dc1 -f k8s/dc1/traefik/values.yml --wait
helm install traefik traefik/traefik -n dc2 -f k8s/dc2/traefik/values.yml --wait


kubectl apply -f k8s/dc1/mock/mock.yml -n dc1
kubectl apply -f k8s/dc1/traefik/traefik.yml -n dc1

kubectl apply -f k8s/dc2/mock/mock.yml -n dc2
kubectl apply -f k8s/dc2/traefik/traefik.yml -n dc2

kubectl apply -f k8s/edge/nginx.yml -n edge
