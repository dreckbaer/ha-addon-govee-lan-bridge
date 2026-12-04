# Govee LAN Bridge – Home Assistant Add-on

A Home Assistant Add-on wrapper for **[govee-lan-bridge](https://github.com/JinjAdmin/govee-lan-bridge.git)** (`swilli23/govee-lan-bridge:2`).

This add-on lets you run the Govee LAN Bridge natively inside **Home Assistant OS (HAOS)** / Supervised without triggering the *Unsupported software (ADR-0014)* warning from standalone Docker containers, and provides native UI configuration fields for your MQTT credentials.

## Features
- Local per-section and per-segment control of Govee lights (e.g., **Govee H60B0 Uplighter** Ripple, Side, and Lower zones) over LAN (UDP port `4003`)—no cloud or API key required.
- Full Home Assistant UI configuration (`mqtt_host`, `mqtt_port`, `mqtt_user`, `mqtt_pass`).
- Automatic MQTT Discovery in Home Assistant.

## Prerequisites
- An active MQTT broker (such as the official **Mosquitto broker** add-on).
- **[Govee to MQTT Bridge](https://github.com/wez/govee2mqtt.git)** running in Home Assistant (used by `govee-lan-bridge` for initial local device discovery).

## Installation

1. In Home Assistant, go to **Settings → Add-ons → Add-on Store**.
2. Click the **three dots (`⋮`)** in the top right corner and select **Repositories**.
3. Paste the URL of this repository and click **Add**:
   ```text
   [https://github.com/dreckbaer/ha-govee-bridge-clean.git](https://github.com/dreckbaer/ha-addon-govee-lan-bridge.git)
   ```
4. Refresh the store (or click **Check for updates**), find **Govee LAN Bridge** under **Custom Govee Bridge**, and click **Install**.

## Configuration

1. Open the **Configuration** tab of the installed **Govee LAN Bridge** add-on.
2. Enter your MQTT broker details:
   - `mqtt_host`: Usually `127.0.0.1` or `core-mosquitto`
   - `mqtt_port`: `1883`
   - `mqtt_user`: Your Home Assistant / MQTT username
   - `mqtt_pass`: Your MQTT password
3. Click **Save** and start the add-on.

## Credits
All core bridge logic, protocol reverse-engineering, and Docker image (`swilli23/govee-lan-bridge`) are created and maintained by **[SamWilliams / JinjAdmin](https://github.com/JinjAdmin/govee-lan-bridge.git)**. This repository only provides the Home Assistant Add-on wrapper (`config.yaml` & `run.sh`).
