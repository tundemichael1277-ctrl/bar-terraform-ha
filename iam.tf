#  Create the IAM Role with a Trust Policy 
resource "aws_iam_role" "ec2_s3_role" {
  name = "ec2-s3-access-role"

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

# Create the IAM Policy for S3 Permissions (Read/Write example)
resource "aws_iam_policy" "s3_access_policy" {
  name        = "ec2-s3-permissions-policy"
  description = "Grants EC2 read and write access to a specific S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        # Permissions for bucket-level actions (e.g., listing files)
        Effect = "Allow"
        Action = [
          "s3:ListBucket"
        ]
        Resource = [
          "*"
        ]
      },
      {
        # Permissions for object-level actions (e.g., uploading and downloading)
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = [
          "*"
        ]
      }
    ]
  })
}

# Attach the IAM Policy to the IAM Role
resource "aws_iam_role_policy_attachment" "attach_s3_policy" {
  role       = aws_iam_role.ec2_s3_role.name
  policy_arn = aws_iam_policy.s3_access_policy.arn
}

# Create the Instance Profile (The bridge to EC2)
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "ec2-s3-instance-profile"
  role = aws_iam_role.ec2_s3_role.name
}

