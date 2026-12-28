# Terraform with AWS: IAM, S3, DynamoDB

## AWS Provider and Credentials

- Terraform needs a region and an access key pair (access key ID and secret access key).
- A region is required even for IAM, which is a global service.
- Do not hardcode keys in `.tf` files. Use one of these instead:

| Method | How |
|---|---|
| Credentials file | `~/.aws/credentials` on the machine running Terraform (created by `aws configure`) |
| Environment variables | `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_REGION` |

```hcl
provider "aws" {
  region = "us-west-2"
}
```

## IAM

IAM manages users and their permissions. A new user has no permissions until a policy is attached.

| Resource | Purpose |
|---|---|
| `aws_iam_user` | Creates a user |
| `aws_iam_policy` | Creates a policy from a JSON document |
| `aws_iam_user_policy_attachment` | Attaches the policy to the user |

```hcl
resource "aws_iam_user" "admin-user" {
  name = "lucy"
  tags = {
    Description = "Technical Team Leader"
  }
}

resource "aws_iam_policy" "adminUser" {
  name   = "AdminUsers"
  policy = file("admin-policy.json")
}

resource "aws_iam_user_policy_attachment" "lucy-admin-access" {
  user       = aws_iam_user.admin-user.name
  policy_arn = aws_iam_policy.adminUser.arn
}
```

- The policy JSON can come from a file with `file()`, or be written inline with heredoc syntax (`<<EOF ... EOF`).
