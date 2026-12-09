#!/bin/sh
delete_secret() {
    ns=$1
    kubectl -n "$ns" delete secret realm-oauth2-proxy-secrets
}

delete_central_secret() {
    kubectl delete -f k8s/central/auth-db-secret.yml -n central
    kubectl delete -f k8s/central/auth-secret.yml -n central
    kubectl delete -f k8s/central/auth-vault.yml -n central
    kubectl delete -f delete secret oauth2-proxy-secret -n central
}

delete_control_plane_secret() {
    kubectl delete -f k8s/control-plane/auth-db-secret.yml -n control-plane
}

delete_secret dc1
delete_secret dc2
delete_central_secret
delete_control_plane_secret