#!/bin/bash
# Auto-unseal Vault after restart
source /root/.vault-credentials
sleep 5
SEALED=$(docker exec vault vault status -format=json 2>/dev/null | python3 -c "import sys,json;print(json.load(sys.stdin).get('sealed','true'))" 2>/dev/null)
if [ "$SEALED" = "True" ] || [ "$SEALED" = "true" ]; then
  docker exec vault vault operator unseal $VAULT_UNSEAL_KEY
  echo "$(date): Vault unsealed" >> /var/log/vault-unseal.log
else
  echo "$(date): Vault already unsealed" >> /var/log/vault-unseal.log
fi
