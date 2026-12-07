# Babylon Auth
Un laboratorio per testare un architettura di autenticazione centralizzata per sistemi distribuiti

## Requirements
1. kubectl 
1. helm

## Requirements to run this in a lab setting
1. docker
1. minikube

## Run lab on K8s
```
./minikube-start.sh
./build-all-images.sh
./minikube-load-images.sh
./k8s-configure.sh
./k8s-start.sh
```

To expose the cluster from your computer run
```
./minikube-tunnel.sh
```

## Stop lab on K8s
```
./k8s-stop.sh
./minikube-stop.sh
```



## Keycloak
Per configurare i segreti e utilizzarli nel realm.json file di import per keycloak, si aspetta un segreto in docker compose come <nome_realm>_<nome_segreto> per farlo finire nel vault con ${vault.<nome_segreto>}

