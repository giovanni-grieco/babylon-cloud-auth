# Babylon Auth
Un laboratorio per testare un architettura di autenticazione centralizzata per sistemi distribuiti

## Requirements
1. kubectl 
1. helm
1. Python 3 with the templater dependency (`python3 -m pip install -r templater/requirements.txt`)

## Requirements to run this in a lab setting
1. docker
1. minikube

## Keycloak
Per configurare i segreti e utilizzarli nel realm.json file di import per keycloak, si aspetta un segreto in docker compose come <nome_realm>_<nome_segreto> per farlo finire nel vault con ${vault.<nome_segreto>}

## Kubernetes secrets
`k8s-create-secrets.sh` renders the Kubernetes secret templates using the repository `.env` file, then applies the generated manifests. Ensure `.env` exists and contains the secret values defined in `secrets.sh`.

