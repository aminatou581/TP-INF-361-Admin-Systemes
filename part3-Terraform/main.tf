provider "aws" {
  region = var.region
}

resource "aws_instance" "server" {
  ami           = var.ami
  instance_type = var.instance
  key_name      = var.keypair

  provisioner "remote-exec" {
    inline = [
      "sudo apt update -y",
      "sudo apt install -y ansible",
      "cd /home/ubuntu/project && ansible-playbook create_users.yml -i inventory.ini"
    ]

    connection {
      type        = "ssh"
      user        = "ubuntu"
      host        = self.public_ip
      private_key = file(var.private_key_path)
    }
  }
}

output "public_ip" {
  value = aws_instance.server.public_ip
}
