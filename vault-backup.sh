#!/bin/bash
source /root/.vault-credentials
BACKUP_DIR=/opt/vault-backups
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
docker exec -e VAULT_ADDR=http://127.0.0.1:8200 -e VAULT_TOKEN=$VAULT_ROOT_TOKEN \
  vault vault operator raft snapshot save /vault/data/snapshot.snap 2>/dev/null
docker cp vault:/vault/data/snapshot.snap $BACKUP_DIR/vault-snapshot-$TIMESTAMP.snap
# Keep only last 7 backups
ls -t $BACKUP_DIR/vault-snapshot-*.snap | tail -n +8 | xargs rm -f 2>/dev/null
echo "$(date): Backup saved to $BACKUP_DIR/vault-snapshot-$TIMESTAMP.snap" >> /var/log/vault-backup.log
