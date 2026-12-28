provider "aws"{
    region = "ca-central-1"
    
}
resource "aws_iam_user" "users" {
    name = "mary"
    tags = {
        description = "User mary"
    }
}
