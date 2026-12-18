sudo chown agent:staff /Users/agent
sudo chmod 755 /Users/agent
sudo chown -R agent:staff /Users/agent/.ssh
sudo chmod 700 /Users/agent/.ssh
sudo chmod 600 /Users/agent/.ssh/authorized_keys
ls -ld /Users/agent /Users/agent/.ssh /Users/agent/.ssh/authorized_keys
echo FLEET_FIX2_DONE
