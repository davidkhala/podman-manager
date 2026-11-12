import {execSync} from "@davidkhala/light/devOps.js";
import {contextsfmt} from "./common.js";

const path = require('node:path');

export const podman = {
    root: '"C:\\Program Files\\RedHat\\Podman\\podman.exe"',
    user: path.join(
        process.env.LOCALAPPDATA,
        'Programs',
        'Podman',
        'podman.exe'
    )
}
export const contexts = (podman) => contextsfmt(execSync(`${podman | 'podman'} system connection list --format=json`))
export const machines = (podman) => JSON.parse(execSync(`${podman | 'podman'} machine inspect`))