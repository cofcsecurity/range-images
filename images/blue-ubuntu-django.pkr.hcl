/*
Web server for the cyber-range: nginx, gunicorn and Flask. cyber-range
(provision/web.sh) installs the ACMEE site at build time. The name is kept so
cyber-range's AMI lookup still finds it; the old Django app is no longer used.
*/
source "amazon-ebs" "ubuntu-web" {
  ami_name              = "blue-ubuntu-django"
  instance_type         = "t2.micro"
  region                = "us-east-1"
  ssh_username          = "ubuntu"
  force_deregister      = true
  force_delete_snapshot = true

  source_ami_filter {
    filters = {
      name                = "ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"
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
  name = "mongodb"

  sources = ["source.amazon-ebs.ubuntu-web"]


  # Setup default blue team users
  provisioner "shell" {
    script = "./scripts/blue_default_users.sh"
  }

  # Set default SSH configuration
  provisioner "shell" {
    script = "./scripts/blue_default_ssh.sh"
  }

  provisioner "shell" {
    script = "./scripts/blue_web_packages.sh"
  }
}
