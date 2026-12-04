#! /bin/bash

# Name: Mail Server Packages
# Notes:
# - Postfix (SMTP), Dovecot (IMAP) and Roundcube webmail on Apache with SQLite.
# - cyber-range configures the domain, mailbox and Roundcube at build time.
# - rsyslog for log forwarding to Security Onion.
# Valid Targets: Blue team Ubuntu mail image

set -e
export DEBIAN_FRONTEND=noninteractive

# cloud-init writes the apt sources on first boot; wait for it
cloud-init status --wait >/dev/null 2>&1 || true

echo "Installing mail server packages..."
echo "postfix postfix/main_mailer_type select Internet Site" | sudo debconf-set-selections
echo "postfix postfix/mailname string mail.range.internal" | sudo debconf-set-selections
echo "roundcube-core roundcube/dbconfig-install boolean true" | sudo debconf-set-selections
echo "roundcube-core roundcube/database-type select sqlite3" | sudo debconf-set-selections
sudo -E apt-get update -qq
sudo -E apt-get upgrade -y -qq
sudo -E apt-get install -y -qq postfix mailutils dovecot-imapd apache2 roundcube roundcube-sqlite3 sqlite3 libapache2-mod-php rsyslog

echo "Done installing mail server packages."
