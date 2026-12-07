kubectl delete -f k8s/edge/nginx.yml -n edge

kubectl delete -f k8s/dc1/mock/mock.yml -n dc1
kubectl delete -f k8s/dc1/traefik/traefik.yml -n dc1

kubectl delete -f k8s/dc2/mock/mock.yml -n dc2
kubectl delete -f k8s/dc2/traefik/traefik.yml -n dc2



helm uninstall traefik -n dc1
helm uninstall traefik -n dc2