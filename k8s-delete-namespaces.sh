delete_namespace(){
    ns=$1
    kubectl delete namespace $ns
}

delete_namespace edge
delete_namespace dc1
delete_namespace dc2
delete_namespace central
delete_namespace control-plane