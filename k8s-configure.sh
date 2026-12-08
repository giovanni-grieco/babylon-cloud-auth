helm repo add traefik https://traefik.github.io/charts
helm repo update


kubectl create namespace dc1
kubectl create namespace dc2
kubectl create namespace edge
kubectl create namespace central
kubectl create namespace control-plane