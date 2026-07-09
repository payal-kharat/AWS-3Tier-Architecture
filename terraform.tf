provider "aws" {
    region = "ap-south-1"
    
  
}

# vpc
resource "aws_vpc" "main" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"
  region = "ap-south-1"
  enable_dns_support = true
  enable_dns_hostnames = true
  tags = {
    Name = "my-vpc"
  }
}

#security group

resource "aws_security_group" "ec2_sg" {
  name   = "ec2-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

   ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    #security_groups = [aws_security_group.ec2_sg.id]
     cidr_blocks = ["0.0.0.0/0"]

  }

  ingress {
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    #security_groups = [aws_security_group.ec2_sg.id]
     cidr_blocks = ["0.0.0.0/0"]

  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

 
}


# subnets
resource "aws_subnet" "subnet1" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.0.0/20"
  availability_zone = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}
resource "aws_subnet" "subnet2" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.16.0/20"
  availability_zone = "ap-south-1b"
  map_public_ip_on_launch = false

  tags = {
    Name = "application-subnet"
  }
}
resource "aws_subnet" "subnet3" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.32.0/20"
  availability_zone = "ap-south-1c"
  map_public_ip_on_launch = false
  tags = {
    Name = "db-subnet"
  }
}

# EC2 Instance in Subnet 1
resource "aws_instance" "server1" {
  ami                    = "ami-0e38835daf6b8a2b9" # Amazon Linux 2023 (ap-south-1)
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.subnet1.id
  associate_public_ip_address = true
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name = "K8S-FCT"

  tags = {
    Name = "jump-server"
  }
}

# EC2 Instance in Subnet 2
resource "aws_instance" "server2" {
  ami                    = "ami-0e38835daf6b8a2b9"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.subnet2.id
  associate_public_ip_address = false
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name = "K8S-FCT"

  tags = {
    Name = "application server"
  }
}

# EC2 Instance in Subnet 3
resource "aws_instance" "server3" {
  ami                    = "ami-0e38835daf6b8a2b9"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.subnet3.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name = "K8S-FCT"

  tags = {
    Name = "db-server"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "My-IGW"
  }
}

# route table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "Public-RT"
  }
}

# subnet association

resource "aws_route_table_association" "public_subnet1" {
  subnet_id      = aws_subnet.subnet1.id
  route_table_id = aws_route_table.public_rt.id
}

#elastic ip

resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = {
    Name = "nat-eip"
  }
}

# nat gateway

resource "aws_nat_gateway" "natgw" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.subnet1.id

  depends_on = [aws_internet_gateway.igw]

  tags = {
    Name = "nat-gateway"
  }
}

#route table

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.natgw.id
  }

  tags = {
    Name = "private-route-table"
  }
}

resource "aws_route_table_association" "private_subnet2" {
  subnet_id      = aws_subnet.subnet2.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_subnet3" {
  subnet_id      = aws_subnet.subnet3.id
  route_table_id = aws_route_table.private_rt.id
}

# db subnet group
resource "aws_db_subnet_group" "mariadb_subnet_group" {
  name = "mariadb-subnet-group"

  subnet_ids = [
    aws_subnet.subnet2.id,
    aws_subnet.subnet3.id
  ]

  tags = {
    Name = "MariaDB-Subnet-Group"
  }
}

# RDS

resource "aws_db_instance" "mariadb" {
  identifier = "mariadb-instance"

  engine         = "mariadb"
  engine_version = "10.11"

  instance_class = "db.t3.micro"

  allocated_storage = 20
  storage_type      = "gp3"

  db_name  = "mydatabase"
  username = "admin"
  password = "admin12345"

  publicly_accessible = false

  vpc_security_group_ids = [
    aws_security_group.ec2_sg.id
  ]

  db_subnet_group_name = aws_db_subnet_group.mariadb_subnet_group.name

  skip_final_snapshot = true

  tags = {
    Name = "MariaDB-RDS"
  }
}