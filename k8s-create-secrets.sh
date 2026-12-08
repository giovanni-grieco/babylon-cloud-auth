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

apply_secret dc1
apply_secret dc2