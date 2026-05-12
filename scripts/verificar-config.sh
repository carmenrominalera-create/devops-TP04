#!/bin/bash

CONFIG="$(cd "$(dirname "$0")/.." && pwd)/config/app-config.yml"

echo "=== Verificación YAML ==="
echo ""

python3 - << PYEOF
import yaml

with open("$CONFIG") as f:
    cfg = yaml.safe_load(f)

print("Entornos configurados:")

for env, data in cfg['environments'].items():

    host  = data['server']['host']
    port  = data['server']['port']
    debug = data['debug']
    reps  = data['replicas']

    print(f"{env:12} host={host:20} port={port} replicas={reps} debug={debug}")

print("")
print("Scripts registrados:")

for s in cfg['scripts']:
    print(f"{s['name']:25} cron={s['schedule']}")
PYEOF
