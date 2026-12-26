#!/bin/sh
delete_secret() {
    ns=$1
    kubectl delete -f k8s/$ns/oauth2-proxy/realm-oauth2-proxy-secret.yml -n $ns
    kubectl delete -f k8s/$ns/blog/blog-secret.yml -n $ns
    kubectl delete -f k8s/$ns/blog/blog-db-secret.yml -n $ns
    kubectl delete -f k8s/$ns/auth/auth-db-secret.yml -n $ns
    kubectl delete -f k8s/$ns/auth/auth-secret.yml -n $ns
    kubectl delete -f k8s/$ns/auth/auth-vault.yml -n $ns
}

delete_central_secret() {
    kubectl delete -f k8s/central/auth-db-secret.yml -n central
    kubectl delete -f k8s/central/auth-secret.yml -n central
    kubectl delete -f k8s/central/auth-vault.yml -n central
    kubectl delete -f k8s/central/oauth2-proxy-secret.yml -n central
}

delete_control_plane_secret() {
    kubectl delete -f k8s/control-plane/auth/auth-db-secret.yml -n control-plane
    kubectl delete -f k8s/control-plane/auth/auth-secret.yml -n control-plane
    kubectl delete -f k8s/control-plane/auth/auth-vault.yml -n control-plane
    kubectl delete -f k8s/control-plane/auth-proxy/auth-proxy-secret.yml -n control-plane
    kubectl delete -f k8s/control-plane/control-plane/control-plane-db-secret.yml -n control-plane
    kubectl delete -f k8s/control-plane/control-plane/control-plane-secret.yml -n control-plane
}

delete_secret dc1
delete_secret dc2
delete_central_secret
delete_control_plane_secret