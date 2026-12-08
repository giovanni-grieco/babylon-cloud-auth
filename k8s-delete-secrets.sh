#!/bin/sh
delete_secret() {
    ns=$1
    kubectl -n "$ns" delete secret realm-oauth2-proxy-secrets
}

delete_secret dc1
delete_secret dc2