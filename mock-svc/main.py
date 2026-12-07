import logging
import os
import signal
import socket
import sys
import threading
import time
import base64
import json

import requests
from flask import Flask, render_template, request

app = Flask(__name__)
app.config["TEMPLATES_AUTO_RELOAD"] = True
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
)
app.logger.setLevel(logging.INFO)


class HealthCheckFilter(logging.Filter):
    """Drop Werkzeug access log lines for Consul's /health checks."""

    def filter(self, record: logging.LogRecord) -> bool:
        return "GET /health " not in record.getMessage()


logging.getLogger("werkzeug").addFilter(HealthCheckFilter())

SELF_REGISTER = os.getenv("SELF_REGISTER", "False") == "True"
SERVICE_NAME = "mock"
SERVICE_PORT = 8888
CONSUL_ADDR = os.getenv("CONSUL_ADDR", "consul")
CONSUL_PORT = os.getenv("CONSUL_PORT", "8500")
MOCK_SVC_REALM = os.getenv("REALM", "UNKNOWN")

# Unique per container; used as the Consul service instance ID.
instance_id = socket.gethostname()


def container_ip() -> str:
    """Return this container's IP on the docker network."""
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        # UDP connect never sends packets; it just selects the route.
        s.connect(("8.8.8.8", 80))
        return s.getsockname()[0]
    finally:
        s.close()


def agent_url() -> str:
    return f"http://{CONSUL_ADDR}:{CONSUL_PORT}/v1/agent"


def register() -> bool:
    payload = {
        "ID": instance_id,
        "Name": SERVICE_NAME,
        "Address": container_ip(),
        "Port": SERVICE_PORT,
        "Tags": [
            "traefik.enable=true",
        ],
        "Check": {
            "HTTP": f"http://{container_ip()}:{SERVICE_PORT}/health",
            "Interval": "10s",
            "Timeout": "2s",
            "DeregisterCriticalServiceAfter": "30s",
        },
    }
    try:
        resp = requests.put(f"{agent_url()}/service/register", json=payload, timeout=5)
        ok = resp.status_code == 200
    except requests.RequestException:
        ok = False
    if ok:
        app.logger.debug(f"registered with Consul as {instance_id} ({payload['Address']})", flush=True)
    return ok


def deregister() -> None:
    try:
        requests.put(f"{agent_url()}/service/deregister/{instance_id}", timeout=5)
        app.logger.debug(f"deregistered {instance_id} from Consul", flush=True)
    except requests.RequestException as exc:
        app.logger.debug(f"deregistration failed: {exc}", flush=True)


def register_loop() -> None:
    while not register():
        time.sleep(5)


def handle_signal(signum, frame):
    deregister()
    sys.exit(0)



if SELF_REGISTER :
    threading.Thread(target=register_loop, daemon=True).start()
    signal.signal(signal.SIGTERM, handle_signal)
    signal.signal(signal.SIGINT, handle_signal)


@app.route("/health")
def health():
    return "ok"


@app.route("/")
def hello_world():
    return render_template("index.html", instance_id=instance_id)

@app.route("/doOperation")
def doOperation():
    # Set by Traefik from oauth2-proxy's answer; this route is behind auth-middleware.

    b64JWTAccessToken: str = request.headers.get("X-Auth-Request-Access-Token")
    #app.logger.info("b64JWTAccessToken: "+b64JWTAccessToken)
    jwtParts: list[str] = b64JWTAccessToken.split(".")
    jwtHeader = jwtParts[0]
    #app.logger.info(jwtHeader)
    jwtBody = jwtParts[1]
    #app.logger.info(jwtBody)
    accessTokenJSON = base64.b64decode(jwtBody+ "==", validate=False)
    #app.logger.info(accessTokenJSON)

    accessToken = json.loads(accessTokenJSON)



    return render_template(
        "doOperation.html",
        instance_id=instance_id,
        instance_realm = MOCK_SVC_REALM,
        user_id=request.headers.get("X-Auth-Request-User", ""),
        username=request.headers.get("X-Auth-Request-Preferred-Username", ""),
        email=request.headers.get("X-Auth-Request-Email", ""),
        groups=request.headers.get("X-Auth-Request-Groups", ""),
        realm=accessToken.get("realm", "B2C"),
        access_token = accessTokenJSON.decode()
    )


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=SERVICE_PORT, debug=True)
