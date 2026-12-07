kubectl delete -f k8s/traefik/traefik.yml -n dc1
kubectl delete -f k8s/mock/mock.yml -n dc1

helm uninstall traefik -n dc1