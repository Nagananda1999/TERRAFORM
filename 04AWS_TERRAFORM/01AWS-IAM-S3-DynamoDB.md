# Terraform with AWS: IAM, S3, DynamoDB

> The tables below list only common resources. Full list: [AWS provider documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs).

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



## S3

S3 stores files as objects in buckets. It is not suitable for an OS or a database.

- Bucket names must be globally unique and DNS-compliant, because each bucket gets a DNS name.

| Resource | Purpose |
|---|---|
| `aws_s3_bucket` | Creates a bucket |
| `aws_s3_object` | Uploads a file to the bucket |
| `aws_s3_bucket_policy` | Controls who can access the bucket (JSON policy) |

```hcl
resource "aws_s3_bucket" "finance" {
  bucket = "finance-12345"
  tags = {
    Description = "Finance and Payroll"
  }
}

resource "aws_s3_object" "finance-2020" {
  bucket = aws_s3_bucket.finance.id
  key    = "finance-2020.doc"                 # object name in the bucket
  source = "/root/finance/finance-2020.doc"   # local file to upload
}
```


## DynamoDB

DynamoDB is a NoSQL database fully managed by AWS.

| Resource | Purpose |
|---|---|
| `aws_dynamodb_table` | Creates a table |
| `aws_dynamodb_table_item` | Adds one item to the table |

```hcl
resource "aws_dynamodb_table" "cars" {
  name         = "cars"
  hash_key     = "VIN"               # primary key
  billing_mode = "PAY_PER_REQUEST"

  attribute {
    name = "VIN"
    type = "S"
  }
}
```