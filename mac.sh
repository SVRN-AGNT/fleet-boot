#!/bin/bash
mkdir -p ~/.ssh && chmod 700 ~/.ssh
grep -q Cvf+d8 ~/.ssh/authorized_keys 2>/dev/null || echo 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICvf+d8+j1O2o5JcYcokYt6WtHguE1uxRlXrC9PY+9a6 hatch' >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
echo FLEET_KEY_INSTALLED; whoami; hostname
