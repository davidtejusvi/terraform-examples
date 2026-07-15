resource "aws_instance" "ec2" {

  ami           = var.ami_id
  instance_type = var.instance_type

  subnet_id = var.subnet_id

  key_name = var.key_name

  vpc_security_group_ids = var.security_group_ids

  associate_public_ip_address = var.associate_public_ip

  root_block_device {

    volume_size = var.volume_size

    volume_type = var.volume_type

    delete_on_termination = var.delete_on_termination
  }

  tags = {
    Name = var.instance_name
  }

}
