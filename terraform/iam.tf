# Trust policy for EC2
data "aws_iam_policy_document" "ec2_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

# IAM Role
resource "aws_iam_role" "this" {
  name               = var.role_name
  assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json
}

# S3 read/write policy (bucket-scoped)
data "aws_iam_policy_document" "s3_rw" {
  # List bucket
  statement {
    effect = "Allow"
    actions = [
      "s3:ListBucket"
    ]
    resources = [
      "arn:aws:s3:::${var.bucket_name}"
    ]
  }

  # Read/write objects
  statement {
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject"
    ]
    resources = [
      "arn:aws:s3:::${var.bucket_name}/*"
    ]
  }
}

resource "aws_iam_policy" "s3_rw" {
  name   = "${var.role_name}-s3-rw"
  policy = data.aws_iam_policy_document.s3_rw.json
}

resource "aws_iam_role_policy_attachment" "attach" {
  role       = aws_iam_role.this.name
  policy_arn = aws_iam_policy.s3_rw.arn
}

data "aws_iam_policy_document" "update_agent_token_document" {
  statement {
    effect = "Allow"
    actions = [
      "secretsmanager:UpdateSecret",
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret",
      "secretsmanager:PutSecretValue"
    ]
    resources = [
      "arn:aws:secretsmanager:eu-west-2:246527059218:secret:spacetraders/agent-token-O666F2"
    ]
  }
}   

resource "aws_iam_policy" "update_agent_token_policy" {
  name   = "${var.role_name}-update-agent-token"
  policy = data.aws_iam_policy_document.update_agent_token_document.json
}

resource "aws_iam_role_policy_attachment" "update_agent_token_attachment" {
  role       = aws_iam_role.this.name
  policy_arn = aws_iam_policy.update_agent_token_policy.arn
}

data "aws_iam_policy_document" "get_account_token_document" {
  statement {
    effect = "Allow"
    actions = [
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret"
    ]
    resources = [
      "arn:aws:secretsmanager:eu-west-2:246527059218:secret:spacetraders/account-token-IQS5NK"
    ]
  }
}   

resource "aws_iam_policy" "get_account_token_policy" {
  name   = "${var.role_name}-get-account-token"
  policy = data.aws_iam_policy_document.get_account_token_document.json
}

resource "aws_iam_role_policy_attachment" "get_account_token_attachment" {
  role       = aws_iam_role.this.name
  policy_arn = aws_iam_policy.get_account_token_policy.arn
}

data "aws_iam_policy_document" "get_grafana_token_document" {
  statement {
    effect = "Allow"
    actions = [
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret"
    ]
    resources = [
      "arn:aws:secretsmanager:eu-west-2:246527059218:secret:spacetraders/grafana-cloud-write-token-Ufv4QK"
    ]
  }
}   

resource "aws_iam_policy" "get_grafana_token_policy" {
  name   = "${var.role_name}-get-grafana-token"
  policy = data.aws_iam_policy_document.get_grafana_token_document.json
}

resource "aws_iam_role_policy_attachment" "get_grafana_token_attachment" {
  role       = aws_iam_role.this.name
  policy_arn = aws_iam_policy.get_grafana_token_policy.arn
}

# Instance profile
resource "aws_iam_instance_profile" "this" {
  name = "${var.role_name}-profile"
  role = aws_iam_role.this.name
}
