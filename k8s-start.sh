./k8s-configure.sh
./k8s-create-namespaces.sh
./k8s-create-secrets.sh

apply() {
    ns=$1
    helm install traefik traefik/traefik -n $ns -f k8s/$ns/traefik/values.yml 
    kubectl apply -f k8s/$ns/mock/mock.yml -n $ns
    kubectl apply -f k8s/$ns/blog/blog-db.yml -n $ns
    kubectl apply -f k8s/$ns/blog/blog.yml -n $ns
    kubectl apply -f k8s/$ns/oauth2-proxy/oauth2-proxy.yml -n $ns
    kubectl apply -f k8s/$ns/traefik/traefik.yml -n $ns
    kubectl apply -f k8s/$ns/auth/auth-db.yml -n $ns
    kubectl apply -f k8s/$ns/auth/auth-cfg.yml -n $ns
    kubectl apply -f k8s/$ns/auth/auth.yml -n $ns
}

apply_edge() {
    kubectl apply -f k8s/edge/nginx.yml -n edge
    kubectl apply -f k8s/edge/mailpit.yml -n edge
}

apply_central() {
    kubectl apply -f k8s/central/auth-db.yml -n central
    kubectl apply -f k8s/central/auth-cfg.yml -n central
    kubectl apply -f k8s/central/auth.yml -n central
}

apply_control_plane() {
    kubectl apply -f k8s/control-plane/auth/auth-db.yml -n control-plane
    kubectl apply -f k8s/control-plane/auth/auth-cfg.yml -n control-plane
    kubectl apply -f k8s/control-plane/auth/auth.yml -n control-plane
    kubectl apply -f k8s/control-plane/auth-proxy/auth-proxy-cfg.yml -n control-plane
    kubectl apply -f k8s/control-plane/auth-proxy/auth-proxy.yml -n control-plane
    kubectl apply -f k8s/control-plane/control-plane/control-plane-db.yml -n control-plane
    kubectl apply -f k8s/control-plane/control-plane/control-plane-cfg.yml -n control-plane
    kubectl apply -f k8s/control-plane/control-plane/control-plane.yml -n control-plane
}

apply dc1
apply dc2
apply_central
apply_control_plane
apply_edge

