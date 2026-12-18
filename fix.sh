chmod 755 /Users/dale
chmod 700 /Users/dale/.ssh
chmod 600 /Users/dale/.ssh/authorized_keys
sudo mkdir -p /Users/agent/.ssh
sudo cp /Users/dale/.ssh/authorized_keys /Users/agent/.ssh/authorized_keys
sudo chown -R agent /Users/agent/.ssh
sudo chmod 700 /Users/agent/.ssh
sudo chmod 600 /Users/agent/.ssh/authorized_keys
echo FLEET_FIX_DONE
