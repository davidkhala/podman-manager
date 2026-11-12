$ErrorActionPreference = "Stop"
function ibm-cloud {
    $env:IBM_API_KEY | podman login -u iamapikey --password-stdin icr.io
}
function ibm-cloud-pak {
    $env:IBM_ENTITLEMENT_KEY | podman login -u cp --password-stdin cp.icr.io
}

if ($args.Count -gt 0) {
    Invoke-Expression ($args -join " ")
}
