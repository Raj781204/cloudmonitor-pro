resource "aws_instance" "monitoring_ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = "dinesh"
  
  # connection block (required for remote-exec)
  connection {
    type        = "ssh"
    user        = "ubuntu"                 # or ec2-user for Amazon Linux
    private_key = file("/home/raj/Downloads/dinesh.pem")      # or absolute path
    host        = self.public_ip
  }

  provisioner "remote-exec" {
  inline = [
    "sudo apt-get update -y",
    "sudo apt-get install -y docker.io",
    "sudo systemctl enable docker",
    "sudo systemctl start docker",
    "sudo docker run -d -p 9090:9090 prom/prometheus",
    "sudo docker run -d -p 3000:3000 grafana/grafana"
  ]
 }
}
