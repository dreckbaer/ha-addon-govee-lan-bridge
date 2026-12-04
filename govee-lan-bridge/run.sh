#!/bin/sh
export MQTT_HOST=$(python3 -c 'import json; print(json.load(open("/data/options.json"))["mqtt_host"])')
export MQTT_PORT=$(python3 -c 'import json; print(json.load(open("/data/options.json"))["mqtt_port"])')
export MQTT_USER=$(python3 -c 'import json; print(json.load(open("/data/options.json"))["mqtt_user"])')
export MQTT_PASS=$(python3 -c 'import json; print(json.load(open("/data/options.json"))["mqtt_pass"])')

exec python3 -u /app/bridge.py
