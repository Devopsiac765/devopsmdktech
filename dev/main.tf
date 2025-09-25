resource "aws_vpc" "my_vpc" {
  cidr_block = "172.16.0.0/16"

  tags = {
    Name = "tf-example"
  }
}

resource "aws_subnet" "my_subnet" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "172.16.10.0/24"

  tags = {
    Name = "tf-example"
  }
}

resource "aws_network_interface" "example" {
  subnet_id   = aws_subnet.my_subnet.id
  private_ips = ["172.16.10.100"]

  tags = {
    Name = "primary_network_interface"
  }
}

resource "aws_instance" "example" {
  ami           = "ami-0a232144cf20a27a5" 
  instance_type = "t3.nano"
  # associate_public_ip_address = true
  # public_ip   = "true"

  primary_network_interface {
    network_interface_id = aws_network_interface.example.id
  }

  tags = {
    Name = "tf-demo"
  }

}