
delete_namespace(){
    ns=$1
    kubectl delete namespace $ns
}

delete_realm(){
    ns=$1
    kubectl delete -f k8s/$ns/mock/mock.yml -n $ns
    kubectl delete -f k8s/$ns/oauth2-proxy/oauth2-proxy.yml -n $ns
    kubectl delete -f k8s/$ns/traefik/traefik.yml -n $ns
    helm uninstall traefik -n $ns
    
}

delete_edge(){
    kubectl delete -f k8s/edge/nginx.yml -n edge
}


delete_realm dc1
delete_realm dc2
delete_edge


./k8s-delete-secrets.sh


delete_namespace edge
delete_namespace dc1
delete_namespace dc2
delete_namespace central
delete_namespace control-plane