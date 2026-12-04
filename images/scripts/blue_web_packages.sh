#! /bin/bash

# Name: Web Server Packages
# Notes:
# - Packages the cyber-range web box needs (nginx in front of gunicorn and the
#   Flask site). cyber-range installs the site itself at build time.
# - rsyslog for log forwarding to Security Onion.
# - Playwright and Chromium for the site's moderation bot.
# Valid Targets: Blue team Ubuntu web image

set -e
export DEBIAN_FRONTEND=noninteractive

# cloud-init writes the apt sources on first boot; wait for it
cloud-init status --wait >/dev/null 2>&1 || true

echo "Installing web server packages..."
sudo -E apt-get update -qq
sudo -E apt-get install -y -qq nginx gunicorn python3-flask python3-pymysql python3-pymongo python3-venv rsyslog

# Headless browser for the site's moderation bot (cyber-range web.sh skips its
# own install when this is present). Keep the version in step with web.sh.
M=/opt/acmee-moderation
sudo python3 -m venv $M/venv
sudo $M/venv/bin/pip install -q 'playwright==1.48.0'
sudo -E PLAYWRIGHT_BROWSERS_PATH=$M/browsers $M/venv/bin/python -m playwright install --with-deps chromium

echo "Done installing web server packages."
