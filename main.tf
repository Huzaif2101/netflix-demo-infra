provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "one" {
  count                  = 3
  ami                    = "ami-0f65bf021ed19be40"
  instance_type          = "c7i-flex.large"
  key_name               = "swiggykp"
  vpc_security_group_ids = ["sg-0450a0be8075ae715"]
  tags = {
    Name = var.instance_names[count.index]
  }
}

variable "instance_names" {
  default = ["jenkins", "tomcat", "Monitoring server"]
}

resource "aws_s3_bucket" "one" {
  bucket = "bucket-dec-29"
  versioning {
    enabled = true
  }
}
