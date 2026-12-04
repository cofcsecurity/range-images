/*
Mail server for the cyber-range: Postfix, Dovecot and Roundcube webmail.
cyber-range (provision/mail.sh) sets the domain, mailbox and webmail config.
*/
source "amazon-ebs" "ubuntu-email" {
  ami_name              = "blue-ubuntu-email"
  instance_type         = "t2.micro"
  region                = "us-east-1"
  ssh_username          = "ubuntu"
  force_deregister      = true
  force_delete_snapshot = true

  source_ami_filter {
    filters = {
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }
    most_recent = true
    owners      = ["099720109477"]
  }

  tag {
    key   = "Name"
    value = "Range Image"
  }
}
build {
  name = "email"

  sources = ["source.amazon-ebs.ubuntu-email"]

  # Setup default blue team users
  provisioner "shell" {
    script = "./scripts/blue_default_users.sh"
  }

  # Set default SSH configuration
  provisioner "shell" {
    script = "./scripts/blue_default_ssh.sh"
  }

  provisioner "shell" {
    script = "./scripts/blue_mail_packages.sh"
  }
}
