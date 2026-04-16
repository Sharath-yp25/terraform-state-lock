#creating EC2 instance
resource "aws_instance" "ins-01" {
  ami           = var.ami
  instance_type = var.ins_type

  tags = {
    Name = "ins-03"
  }
}