#!/bin/bash
# Private tunnel: http://localhost:8998 -> PersonaPlex on the GPU cluster. Ctrl+C to stop.
export KUBECONFIG="${KUBECONFIG:-$HOME/Downloads/Project-X-Mumbai-kubeconfig.yaml}"
export KUBECTL_PORT_FORWARD_WEBSOCKETS=false
KUBECTL="${KUBECTL:-/tmp/claude-1001/s/260269972845/scratchpad/kube/kubectl}"
while true; do
  "$KUBECTL" -n personaplex port-forward --address 127.0.0.1 deploy/personaplex 8998:8998
  echo "$(date +%T) tunnel dropped, reconnecting"; sleep 1
done
