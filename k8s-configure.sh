# adding traefik chart
helm repo add traefik https://traefik.github.io/charts
helm repo update

# Configuring cloudnative postgres operator
kubectl apply --server-side -f https://raw.githubusercontent.com/cloudnative-pg/cloudnative-pg/release-1.30/releases/cnpg-1.30.2.yaml

# The browser reaches auth.babylon.test through /etc/hosts (localhost), but pods
# only see cluster DNS, so oauth2-proxy and Keycloak cannot resolve the public
# names. Alias them to the edge NGINX, which routes by Host header, so in-cluster
# clients keep using the public URLs (and the issuer stays consistent).
# `answer auto` rewrites the response owner name back to the queried name; Go's
# resolver (oauth2-proxy) discards answers whose name does not match the query.
# The Corefile is edited in Python: BSD awk (macOS) rejects newlines in -v values.
configure_dns_aliases() {
    payload=$(kubectl -n kube-system get configmap coredns -o jsonpath='{.data.Corefile}' |
        python3 -c '
import json
import sys

MARKER = "# keycloak public hostnames (k8s-configure.sh)"
RULES = [
    "    " + MARKER,
    "    rewrite name exact auth.babylon.test edge-nginx.edge.svc.cluster.local answer auto",
    "    rewrite name exact auth.dc1.babylon.test edge-nginx.edge.svc.cluster.local answer auto",
    "    rewrite name exact auth.dc2.babylon.test edge-nginx.edge.svc.cluster.local answer auto",
    "    rewrite name exact auth.control-plane.babylon.test edge-nginx.edge.svc.cluster.local answer auto",
]

corefile = sys.stdin.read()
if MARKER in corefile:
    sys.exit(0)

lines = corefile.splitlines()
anchors = ("ready", ".:53 {")
for anchor in anchors:
    for index, line in enumerate(lines):
        if line.strip() == anchor:
            lines[index + 1:index + 1] = RULES
            print(json.dumps({"data": {"Corefile": "\n".join(lines) + "\n"}}))
            sys.exit(0)

sys.exit("coredns: no anchor found in the Corefile")
') || return 1

    [ -n "$payload" ] || return 0

    kubectl -n kube-system patch configmap coredns --type merge -p "$payload"
    # Restart instead of waiting for the reload plugin's poll interval.
    kubectl -n kube-system rollout restart deploy/coredns
    kubectl -n kube-system rollout status deploy/coredns
}

configure_dns_aliases

#sleeptime=5
#echo "sleeping for $sleeptime seconds"
#sleep "$sleeptime"