#!/bin/bash

#Get talos schematic ID and update inventory.yaml
resp=$(curl -X POST --data-binary @configs/schematic.yaml https://factory.talos.dev/schematics)
schematic=$(echo $resp | jq -r '.id')
yq -i ".talos_factory_key = \"$schematic\"" configs/inventory.yaml

#Decrypt tfvars
sops --decrypt configs/external.tfvars.json > tmp/external.tfvars.json
sops --decrypt configs/connect_secret.sops.yaml > tmp/connect_secret.yaml
sops --decrypt configs/talos_state.json > tmp/talos_state.json

#Build gomplate templates
gomplate -f configs/machineconfig.yaml.tmpl
gomplate -f configs/cluster-build.tfvars.tmpl
