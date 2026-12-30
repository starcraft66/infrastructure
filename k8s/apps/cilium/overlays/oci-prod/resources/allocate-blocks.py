"""Gives this worker a block of pod addresses and tells Cilium about it.

The blocks sit on the worker's own VNIC, so the VCN routes to them without an
overlay. They vanish with their node. Safe to run repeatedly: blocks are found
again by their tag.

nat-pods.sh translates pod IPv4 leaving the VCN, fed through ENV_FILE.
"""

import ipaddress
import json
import os
import ssl
import subprocess
import time
import urllib.error
import urllib.request

NODE = os.environ["NODE_NAME"]
# Several small IPv4 blocks: node addresses fragment the worker /24, so large
# aligned blocks do not fit
BLOCK_SIZE = {4: 28, 6: 112}
BLOCK_COUNT = {4: 4, 6: 1}
TAG = "pod-cidr"
NODE_LABEL = "tdude.co/node"
ENV_FILE = "/run/cilium-blocks/env"
ACCOUNT = "/var/run/secrets/kubernetes.io/serviceaccount"
POOLS = "/apis/cilium.io/v2alpha1/ciliumpodippools"
CONFIGS = "/apis/cilium.io/v2/namespaces/kube-system/ciliumnodeconfigs"


def metadata(path):
    request = urllib.request.Request(
        f"http://169.254.169.254/opc/v2/{path}/",
        headers={"Authorization": "Bearer Oracle"},
    )
    with urllib.request.urlopen(request, timeout=10) as response:
        return json.load(response)


def oci(*args):
    out = subprocess.run(
        ["oci", *args], check=True, capture_output=True, text=True, timeout=300
    ).stdout
    return json.loads(out)["data"] if out.strip() else []


def k8s(method, path, body=None):
    host = os.environ["KUBERNETES_SERVICE_HOST"]
    with open(f"{ACCOUNT}/token") as token:
        headers = {"Authorization": f"Bearer {token.read()}"}
    if method == "PATCH":
        headers["Content-Type"] = "application/apply-patch+yaml"
    request = urllib.request.Request(
        f"https://{host}:{os.environ['KUBERNETES_SERVICE_PORT']}{path}",
        data=None if body is None else json.dumps(body).encode(),
        headers=headers,
        method=method,
    )
    context = ssl.create_default_context(cafile=f"{ACCOUNT}/ca.crt")
    with urllib.request.urlopen(request, context=context, timeout=30) as response:
        return json.load(response)


def apply(path, body):
    return k8s("PATCH", f"{path}?fieldManager=block-allocator&force=true", body)


def network(address, length):
    return str(ipaddress.ip_network(f"{address}/{length}", strict=False))


def blocks(vnic, version):
    listing = "private-ip" if version == 4 else "ipv6"
    found = [
        network(item["ip-address"], item["cidr-prefix-length"])
        for item in oci("network", listing, "list", "--vnic-id", vnic, "--all")
        if TAG in item.get("freeform-tags", {})
    ]
    create = ("vnic", "assign-private-ip") if version == 4 else ("ipv6", "create")
    while len(found) < BLOCK_COUNT[version]:
        item = oci(
            "network", *create,
            "--vnic-id", vnic,
            "--cidr-prefix-length", str(BLOCK_SIZE[version]),
            "--freeform-tags", json.dumps({TAG: "true"}),
        )
        found.append(network(item["ip-address"], item["cidr-prefix-length"]))
        print(f"attached {found[-1]}")
    return sorted(found)


def write_env(v4):
    with open(f"{ENV_FILE}.tmp", "w") as out:
        out.write(f'BLOCKS="{" ".join(v4)}"\n')
    os.replace(f"{ENV_FILE}.tmp", ENV_FILE)


def restart_agent():
    pods = k8s(
        "GET",
        "/api/v1/namespaces/kube-system/pods"
        f"?labelSelector=k8s-app%3Dcilium&fieldSelector=spec.nodeName%3D{NODE}",
    )
    for pod in pods["items"]:
        name = pod["metadata"]["name"]
        k8s("DELETE", f"/api/v1/namespaces/kube-system/pods/{name}")
        print("restarted the Cilium agent to pick up its pool")


def reconcile(pool, v4, v6):
    apply(f"{POOLS}/{pool}", {
        "apiVersion": "cilium.io/v2alpha1",
        "kind": "CiliumPodIPPool",
        "metadata": {"name": pool, "labels": {NODE_LABEL: NODE}},
        "spec": {
            "ipv4": {"cidrs": v4, "maskSize": BLOCK_SIZE[4]},
            "ipv6": {"cidrs": v6, "maskSize": BLOCK_SIZE[6]},
        },
    })

    try:
        current = k8s("GET", f"{CONFIGS}/{NODE}")["spec"]["defaults"]
    except urllib.error.HTTPError as error:
        if error.code != 404:
            raise
        current = {}
    apply(f"{CONFIGS}/{NODE}", {
        "apiVersion": "cilium.io/v2",
        "kind": "CiliumNodeConfig",
        "metadata": {"name": NODE, "namespace": "kube-system"},
        "spec": {
            "nodeSelector": {"matchLabels": {"kubernetes.io/hostname": NODE}},
            "defaults": {"ipam-default-ip-pool": pool},
        },
    })
    if current.get("ipam-default-ip-pool") != pool:
        restart_agent()

    # Pools of replaced nodes: their blocks are already gone
    nodes = {n["metadata"]["name"] for n in k8s("GET", "/api/v1/nodes")["items"]}
    for item in k8s("GET", POOLS)["items"]:
        name = item["metadata"]["name"]
        owner = item["metadata"].get("labels", {}).get(NODE_LABEL)
        if owner and name != pool and (owner == NODE or owner not in nodes):
            k8s("DELETE", f"{POOLS}/{name}")
            print(f"deleted stale pool {name}")
    for item in k8s("GET", CONFIGS)["items"]:
        name = item["metadata"]["name"]
        ours = item["spec"]["defaults"].get("ipam-default-ip-pool", "").startswith("node-")
        if ours and name not in nodes:
            k8s("DELETE", f"{CONFIGS}/{name}")
            print(f"deleted stale node config {name}")


def main():
    instance = metadata("instance")["id"]
    vnic = metadata("vnics")[0]["vnicId"]
    pool = f"node-{instance[-12:]}"
    ready = False
    while True:
        try:
            v4, v6 = blocks(vnic, 4), blocks(vnic, 6)
            write_env(v4)
            reconcile(pool, v4, v6)
            if not ready:
                print(f"{NODE}: pool {pool} holds {v4} and {v6}")
            ready = True
            time.sleep(300)
        except subprocess.CalledProcessError as error:
            message = " ".join(error.stderr.split())[:900]
            print(f"{' '.join(error.cmd[:4])} failed: {message}")
            time.sleep(30)
        except Exception as error:  # the CRDs appear once Cilium's operator runs
            print(f"retrying: {error}")
            time.sleep(30)


main()
