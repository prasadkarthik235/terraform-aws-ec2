############################################
# IAM Role
############################################

resource "aws_iam_role" "ec2_role" {

  name = "${var.environment}-ec2-role"

  assume_role_policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {

        Effect = "Allow"

        Principal = {

          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}

############################################
# SSM Managed Policy
############################################

resource "aws_iam_role_policy_attachment" "ssm" {

  role = aws_iam_role.ec2_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

############################################
# Instance Profile
############################################

resource "aws_iam_instance_profile" "this" {

  name = "${var.environment}-instance-profile"

  role = aws_iam_role.ec2_role.name
}

############################################
# EC2 Instance
############################################

resource "aws_instance" "this" {

  ami = var.ami_id

  instance_type = var.instance_type

  subnet_id = var.subnet_id

  vpc_security_group_ids = [

    var.security_group_id
  ]

  key_name = var.key_name

  iam_instance_profile = aws_iam_instance_profile.this.name

  associate_public_ip_address = true

  user_data = file("${path.module}/user_data.sh")

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {

    volume_size = 20

    volume_type = "gp3"

    encrypted = true
  }

  tags = {

    Name = var.instance_name

    Environment = var.environment
  }
}