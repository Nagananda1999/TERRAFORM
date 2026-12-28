resource "aws_iam_user" "admin-user" {
    name = "admin"
    tags = {
        description = "admin user"
    }
}

resource "aws_iam_policy" "admin-policy"{
    name = "admin-policy"
    policy = <<EOF
    {
        "Version": "2012-10-17",
        "Statement": [
            {
                "Effect": "Allow",
                "Action": "*",
                "Resource": "*"
            }
        ]
    }
    EOF
}

resource "aws_iam_user_policy_attachment" "admin-policy-attachment"{
    user = aws_iam_user.admin-user.name
    policy_arn = aws_iam_policy.admin-policy.arn
}