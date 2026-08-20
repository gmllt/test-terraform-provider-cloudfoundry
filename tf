#!/bin/sh
set -eu

DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export TF_CLI_CONFIG_FILE="$DIR/terraform.local.tfrc"

exec terraform "$@"
