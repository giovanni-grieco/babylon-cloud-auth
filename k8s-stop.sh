delete_realm(){
    ns=$1
    kubectl delete -f k8s/$ns/auth/auth.yml -n $ns
    kubectl delete -f k8s/$ns/auth/auth-cfg.yml -n $ns
    kubectl delete -f k8s/$ns/auth/auth-db.yml -n $ns
    kubectl delete -f k8s/$ns/traefik/traefik.yml -n $ns
    kubectl delete -f k8s/$ns/mock/mock.yml -n $ns
    kubectl delete -f k8s/$ns/blog/blog.yml -n $ns
    kubectl delete -f k8s/$ns/blog/blog-db.yml -n $ns
    kubectl delete -f k8s/$ns/oauth2-proxy/oauth2-proxy.yml -n $ns
    helm uninstall traefik -n $ns
    
}

delete_edge(){
    kubectl delete -f k8s/edge/mailpit.yml -n edge
    kubectl delete -f k8s/edge/nginx.yml -n edge
}

delete_central(){
    kubectl delete -f k8s/central/auth.yml -n central
    kubectl delete -f k8s/central/auth-cfg.yml -n central
    kubectl delete -f k8s/central/auth-db.yml -n central
}

delete_control_plane(){
    kubectl delete -f k8s/control-plane/control-plane/control-plane.yml -n control-plane
    kubectl delete -f k8s/control-plane/control-plane/control-plane-cfg.yml -n control-plane
    kubectl delete -f k8s/control-plane/control-plane/control-plane-db.yml -n control-plane
    kubectl delete -f k8s/control-plane/auth-proxy/auth-proxy.yml -n control-plane
    kubectl delete -f k8s/control-plane/auth-proxy/auth-proxy-cfg.yml -n control-plane
    kubectl delete -f k8s/control-plane/auth/auth.yml -n control-plane
    kubectl delete -f k8s/control-plane/auth/auth-cfg.yml -n control-plane
    kubectl delete -f k8s/control-plane/auth/auth-db.yml -n control-plane
}

delete_realm dc1
delete_realm dc2
delete_central
delete_control_plane
delete_edge


./k8s-delete-secrets.sh
./k8s-delete-namespaces.sh