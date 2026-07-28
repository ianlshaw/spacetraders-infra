packer {
  required_plugins {
    amazon = {
      version = ">= 1.2.8"
      source  = "://github.com"
    }
  }
}

source "amazon-ebs" "amazon-linux" {
  ami_name      = "spacetraders-{{timestamp}}"
  instance_type = "t3.micro"
  region        = "eu-west-2"

  source_ami_filter {
    filters = {
      name                = "al2023-ami-2023*-kernel-6.1-x86_64"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }
    most_recent = true
    owners      = ["137112412989"] # Official AWS Owner ID
  }
  ssh_username = "ec2-user"
}

build {
  sources = ["source.amazon-ebs.amazon-linux"]

  provisioner "file" {
    source      = "spacetraders.service"
    destination = "/tmp/spacetraders.service"
  }

  provisioner "shell" {
    inline = [
      "sudo mv /tmp/spacetraders.service /etc/systemd/system/spacetraders.service",
      "sudo chmod 644 /etc/systemd/system/spacetraders.service",
      "sudo systemctl daemon-reload",
      "sudo systemctl enable spacetraders.service"
    ]
  }

  provisioner "file" {
    source      = "poll-interuption-warning.service"
    destination = "/tmp/poll-interuption-warning.service"
  }

  provisioner "shell" {
    inline = [
      "sudo mv /tmp/poll-interuption-warning.service /etc/systemd/system/poll-interuption-warning.service",
      "sudo chmod 644 /etc/systemd/system/poll-interuption-warning.service",
      "sudo systemctl daemon-reload",
    ]
  }

  provisioner "file" {
    source      = "poll-interuption-warning.timer"
    destination = "/tmp/poll-interuption-warning.timer"
  }

  provisioner "shell" {
    inline = [
      "sudo mv /tmp/poll-interuption-warning.timer /etc/systemd/system/poll-interuption-warning.timer",
      "sudo chmod 644 /etc/systemd/system/poll-interuption-warning.timer",
      "sudo systemctl daemon-reload",
      "sudo systemctl enable --now  spacetraders.timer"
      "sudo systemctl daemon-reexec"
    ]
  }

  provisioner "shell" {
    inline = [
      "git clone https://github.com/ianlshaw/go-spacetrading.git"
    ]

}

