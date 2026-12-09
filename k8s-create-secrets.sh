#!/bin/sh
set -e
set -a; . ./.env; set +a

apply_secret() {
    ns=$1
    kubectl -n "$ns" create secret generic realm-oauth2-proxy-secrets \
        --from-literal=OAUTH2_PROXY_CLIENT_SECRET="$OAUTH2_PROXY_OIDC_CLIENT_SECRET" \
        --from-literal=OAUTH2_PROXY_COOKIE_SECRET="$OAUTH2_PROXY_COOKIE_SECRET" \
        --dry-run=client -o yaml | kubectl apply -f -
}

apply_central_secret() {
    kubectl apply -f k8s/central/auth-db-secret.yml -n central
    kubectl apply -f k8s/central/auth-secret.yml -n central
    kubectl apply -f k8s/central/auth-vault.yml -n central
    kubectl -n central create secret generic oauth2-proxy-secret \
        --from-literal=OAUTH2_PROXY_CLIENT_SECRET="$OAUTH2_PROXY_OIDC_CLIENT_SECRET" \
        --dry-run=client -o yaml | kubectl apply -f -
}

apply_control_plane_secret() {
    kubectl apply -f k8s/control-plane/auth-db-secret.yml -n control-plane
}

apply_secret dc1
apply_secret dc2
apply_central_secret
apply_control_plane_secret