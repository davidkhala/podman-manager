set -e
ibm-cloud() {
	if [ -n "${IBM_API_KEY:-}" ]; then
		echo "$IBM_API_KEY" | podman login -u iamapikey --password-stdin icr.io
	else
		podman login -u iamapikey icr.io
	fi
}
ibm-cloud-pak() {
	if [ -n "${IBM_ENTITLEMENT_KEY:-}" ]; then
		echo "$IBM_ENTITLEMENT_KEY" | podman login -u cp --password-stdin cp.icr.io
	else
		podman login -u cp cp.icr.io
	fi
}
docker-hub() {
	podman login docker.io
}

$@
