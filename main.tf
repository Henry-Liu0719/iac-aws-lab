# 1. 宣告使用 AWS Provider
provider "aws" {
  region = "ap-northeast-1" # 例如東京區
}

# 2. 建立一個 VPC
resource "aws_vpc" "main_vpc" {
  cidr_block = "10.0.0.0/16"
}

# 3. 建立一個 Subnet
resource "aws_subnet" "main_subnet" {
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-northeast-1a"
  map_public_ip_on_launch = true
}

# 4. 建立一台 EC2
resource "aws_instance" "web" {
  ami                    = "ami-09ebacdc178ae23b7" # 這裡要換成該區域可用的 AMI ID
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.main_subnet.id
}

