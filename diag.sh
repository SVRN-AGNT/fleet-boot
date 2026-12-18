#!/bin/bash
echo USER=$(whoami) HOME=$HOME
id
ls -ld ~ ~/.ssh ~/.ssh/authorized_keys
wc -l ~/.ssh/authorized_keys; cut -c1-50 ~/.ssh/authorized_keys
dscl . -read /Users/$(whoami) NFSHomeDirectory UniqueID
