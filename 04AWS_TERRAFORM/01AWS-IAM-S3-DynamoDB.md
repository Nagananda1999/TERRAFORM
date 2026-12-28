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

