#!/bin/sh
set -e
cd "$(dirname "$0")"

render_and_apply_secret() {
    template=$1
    python3 templater/templater.py .env "$template"
    kubectl apply -f "${template%.template}"
}

render_and_apply_secret k8s/central/auth-db-secret.yml.template
render_and_apply_secret k8s/central/auth-secret.yml.template
render_and_apply_secret k8s/central/auth-vault.yml.template
render_and_apply_secret k8s/central/oauth2-proxy-secret.yml.template

render_and_apply_secret k8s/control-plane/auth/auth-db-secret.yml.template
render_and_apply_secret k8s/control-plane/auth/auth-secret.yml.template
render_and_apply_secret k8s/control-plane/auth/auth-vault.yml.template
render_and_apply_secret k8s/control-plane/auth-proxy/auth-proxy-secret.yml.template
render_and_apply_secret k8s/control-plane/control-plane/control-plane-db-secret.yml.template
render_and_apply_secret k8s/control-plane/control-plane/control-plane-secret.yml.template

render_and_apply_secret k8s/dc1/oauth2-proxy/realm-oauth2-proxy-secrets.yml.template
render_and_apply_secret k8s/dc1/blog/blog-secret.yml.template
render_and_apply_secret k8s/dc1/blog/blog-db-secret.yml.template
render_and_apply_secret k8s/dc1/auth/auth-db-secret.yml.template
render_and_apply_secret k8s/dc1/auth/auth-secret.yml.template
render_and_apply_secret k8s/dc1/auth/auth-vault.yml.template

render_and_apply_secret k8s/dc2/oauth2-proxy/realm-oauth2-proxy-secrets.yml.template
render_and_apply_secret k8s/dc2/blog/blog-secret.yml.template
render_and_apply_secret k8s/dc2/blog/blog-db-secret.yml.template
render_and_apply_secret k8s/dc2/auth/auth-db-secret.yml.template
render_and_apply_secret k8s/dc2/auth/auth-secret.yml.template
render_and_apply_secret k8s/dc2/auth/auth-vault.yml.template
