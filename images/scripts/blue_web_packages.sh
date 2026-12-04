#! /bin/bash

# Name: Web Server Packages
# Notes:
# - Packages the cyber-range web box needs (nginx in front of gunicorn and the
#   Flask site). cyber-range installs the site itself at build time.
# - rsyslog for log forwarding to Security Onion.
# Valid Targets: Blue team Ubuntu web image

set -e
export DEBIAN_FRONTEND=noninteractive

# cloud-init writes the apt sources on first boot; wait for it
cloud-init status --wait >/dev/null 2>&1 || true

echo "Installing web server packages..."
sudo -E apt-get update -qq
sudo -E apt-get install -y -qq nginx gunicorn python3-flask python3-pymysql python3-pymongo python3-venv rsyslog

echo "Done installing web server packages."
