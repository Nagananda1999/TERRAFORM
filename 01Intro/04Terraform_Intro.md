# Introduction to Terraform

**Terraform** is a free, open-source IaC tool by **HashiCorp**.

## 1. Why Terraform?

- Works across multiple platforms (AWS, Azure, GCP, on-premises, and more)
- Uses **providers** to manage each platform through its API
- Code is written in **HCL** (HashiCorp Configuration Language)
- **Declarative**: you describe the desired state, and Terraform makes it happen

## 2. Key Concepts

- **Resource**: any object Terraform manages (file, VM, database, cloud service, etc.)
- **Lifecycle**: Terraform handles a resource from creation through configuration to deletion
- **State**: Terraform records the current infrastructure and keeps it matching the code

## 3. HCL Syntax

```hcl
<block> "<provider>_<resource-type>" "<resource-name>" {
  key1 = value1
  key2 = value2
}
```

- **block**: type of block, e.g. `resource`
- **provider_resource-type**: e.g. `local_file` means provider `local`, type `file`
- **resource-name**: your own name for the resource
- **arguments**: key-value pairs; each resource type expects its own arguments

## 4. Examples

**Local file**

```hcl
resource "local_file" "pet" {
  filename = "/root/pets.txt"
  content  = "We love pets!"
}
```

**AWS EC2 instance**

```hcl
resource "aws_instance" "webserver" {
  ami           = "ami-123"
  instance_type = "t2.micro"
}
```

**AWS S3 bucket**

```hcl
resource "aws_s3_bucket" "data" {
  bucket = "web-server-bucket"
}
```

## 5. Terraform Workflow

- **Init** (`terraform init`): sets up the working directory and downloads the required providers
- **Plan** (`terraform plan`): shows the changes needed to reach the desired state
- **Apply** (`terraform apply`): makes those changes on the target environment
- **Show** (`terraform show`): displays details of the created resources
