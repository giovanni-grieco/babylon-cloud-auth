helm install traefik traefik/traefik -n dc1 -f k8s/dc1/traefik/values.yml 
helm install traefik traefik/traefik -n dc2 -f k8s/dc2/traefik/values.yml


kubectl apply -f k8s/dc1/mock/mock.yml -n dc1
kubectl apply -f k8s/dc1/oauth2-proxy/oauth2-proxy.yml -n dc1
kubectl apply -f k8s/dc1/traefik/traefik.yml -n dc1

kubectl apply -f k8s/dc2/mock/mock.yml -n dc2
kubectl apply -f k8s/dc2/oauth2-proxy/oauth2-proxy.yml -n dc2
kubectl apply -f k8s/dc2/traefik/traefik.yml -n dc2

kubectl apply -f k8s/edge/nginx.yml -n edge
