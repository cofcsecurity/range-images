# range-images

A collection of Amazon Machine Images built with Packer for blue team simulations.

Some of these images are intentionally compromised/misconfigured/insecure and they should not be exposed publicly to the internet.

## Images

### Blue

Images (mis)configured for blue team use.

| Name | Operating System | Version | Description |
| ---- | ---------------- | ------- | ----------- |
| blue-debian-dnsmasq | Debian | 9 | Debian image configured with dnsmasq |
| blue-redhat-lamp | Red Hat Linux | 7.0 | Red Hat image configured as a LAMP stack |
| blue-ubuntu-lamp | Ubuntu Server | 18.04 | Ubuntu Server image configured as a LAMP stack |
| blue-ubuntu-mongodb | Ubuntu Server | 18.04 | Ubuntu Server image configured with MongoDB |
| blue-ubuntu-splunk | Ubuntu Server | 18.04 | Splunk SIEM for network/event monitoring|
| blue-ubuntu-workstation | Ubuntu Server | 16.04 | Ubuntu workstation |
| blue-ubuntu-practice | Ubuntu Server | 18.04 | Ubuntu practice |
| blue-ubuntu-wordpress | Ubuntu Server | 18.04 | Basic Wordpress site sitting on our LAMP stack AMI

### Red

Images configured for red team use.

| Name | Operating System | Version | Description |
| ---- | ---------------- | ------- | ----------- |
| red-kali | Kali Linux | 2021.3 | Kali image preinstalled with a variety of tools |

## Used by cyber-range

[cyber-range](https://github.com/cofcsecurity/cyber-range) looks these AMIs up by
name (`images.tf`). The images carry the packages; cyber-range configures them
at build time.

| Box | AMI name | Template | Baked in |
| --- | -------- | -------- | -------- |
| dns | blue-debian-dnsmasq | `blue-debian-dnsmasq.pkr.hcl` | dnsmasq, rsyslog |
| web | blue-ubuntu-django | `blue-ubuntu-django.pkr.hcl` | nginx, gunicorn, Flask, PyMySQL, PyMongo, Playwright with Chromium, rsyslog |
| mysql | blue-centOS-mysql | `blue-centos-mysql.pkr.hcl` | MySQL |
| samba | blue-centOS-samba | `blue-centos-samba.pkr.hcl` | Samba |
| mail | blue-ubuntu-email | `blue-ubuntu-email.pkr.hcl` | Postfix, Dovecot, Roundcube on Apache, rsyslog |
| mongo | blue-ubuntu-mongodb | `blue-ubuntu-mongodb.pkr.hcl` | MongoDB |
| kali | red-kali | `red-kali.pkr.hcl` | Kali tools |
| dc | import-ami-0f808d07ca3fa3e2c | none | imported VM, already a domain controller |
| fs, ws1, ws2 | import-ami-02c9d05d585fe5474 | none | imported VM |

Things in the images that cyber-range undoes or works around:

- `blue_default_users.sh` creates the same users with the same passwords on
  every Linux image (including `gold` and the hidden `sysproc`, both sudo) and
  sets `root:root`. cyber-range deletes these users and locks root's password,
  since no login may work on more than one box.
- `blue_default_ssh.sh` allows root login and empty passwords. cyber-range leaves
  this for Blue to find.
- The two Windows AMIs are imported VMs, not built from
  `blue-windows2022-ad.pkr.hcl`. They ship a `Test1` account (cyber-range
  disables it) and a MariaDB service on 3306.
