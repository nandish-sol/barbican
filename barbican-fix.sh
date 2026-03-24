#!/bin/bash
# Reinstall hvac in Barbican containers after recreation
echo "Installing hvac in Barbican containers..."
docker exec barbican_api pip install hvac -q 2>/dev/null
docker exec barbican_worker pip install hvac -q 2>/dev/null
docker exec barbican_keystone_listener pip install hvac -q 2>/dev/null
echo "hvac installed in all Barbican containers"
