create_namespace(){
    ns=$1
    kubectl create namespace $ns
}

create_namespace edge
create_namespace dc1
create_namespace dc2
create_namespace central
create_namespace control-plane