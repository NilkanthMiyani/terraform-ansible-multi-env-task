# key-pair (login)
resource "aws_key_pair" "deployer" {
  key_name   = "${var.env}-infra-app-key"
  public_key = file("/home/nmiyani/.ssh/terra-key-ec2.pub") #path to your public key

  tags = {
    Environment = var.env
  }
}
# VPC & security group

resource "aws_default_vpc" "default" {
  
}

resource "aws_security_group" "my_security_group" {
    name = "${var.env}-infra-app-sg"
    description = "this is tf genereated security group"
    vpc_id = aws_default_vpc.default.id #interpolated reference - inherent value from another resource 

    #inbound rule - ingress
    ingress{
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "allow ssh from anywhere"
    }

    ingress{
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "allow http from anywhere"
    }

    #outbound rule - egress
    egress{
      from_port = 0
      to_port   = 0
      protocol  = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
    
    tags = {
      Name = "${var.env}-infra-app-sg"
    }

}


# EC2 instance

resource "aws_instance" "my_ec2_instance" { 
    count = var.instance_count

  depends_on = [ aws_security_group.my_security_group, aws_key_pair.deployer ]

  # count = 2 # meta argument to create multiple instances
  ami           = var.ec2_ami_id #ubuntu server 20.04 LTS in us-east-1
  instance_type = var.instance_type
  key_name      = aws_key_pair.deployer.key_name
  security_groups = [aws_security_group.my_security_group.name]
  root_block_device {
    volume_size = var.env == "prod" ? 20 : 10
    volume_type = "gp3" 
  }
  # user_data = file("script.sh")  you cab also use user data to run script at the time of instance launch

  tags = {
    Name = "${var.env}-infra-app-insance"
    Environment = var.env
  }
}


# import from aws (ec2 instance) cmd - terraform import aws_instance.my_ec2_instance i-0d3f7f1eEXAMPLE
# resource "aws_instance" "terra_server_remote" {
#   ami           = "unknown"
#   instance_type = "unknown"
#   user_data = file("script.sh")
# }