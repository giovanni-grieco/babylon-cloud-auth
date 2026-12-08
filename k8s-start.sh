./k8s-configure.sh
./k8s-create-secrets.sh

apply() {
    ns=$1
    helm install traefik traefik/traefik -n $ns -f k8s/$ns/traefik/values.yml 
    kubectl apply -f k8s/$ns/mock/mock.yml -n $ns
    kubectl apply -f k8s/$ns/oauth2-proxy/oauth2-proxy.yml -n $ns
    kubectl apply -f k8s/$ns/traefik/traefik.yml -n $ns
}

apply dc1
apply dc2

kubectl apply -f k8s/edge/nginx.yml -n edge
