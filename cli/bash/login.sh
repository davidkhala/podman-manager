set -e
ibm-cloud() {
	echo $IBM_API_KEY | podman login -u iamapikey --password-stdin icr.io

}
ibm-cloud-pak() {
	echo $IBM_ENTITLEMENT_KEY | podman login -u cp --password-stdin cp.icr.io
}
$@
