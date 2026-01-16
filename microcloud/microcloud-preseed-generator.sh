initiator_address: $NODE_IP
session_passphrase: 83P27XWKbDczUyE7xaX3pgVfaEacfQ2qiQ0r6gPb
session_timeout: 300
systems:
- name: $HOSTNAME 
  address: $NODE_IP
  storage:
    local:
      path: $DISK
      wipe: true