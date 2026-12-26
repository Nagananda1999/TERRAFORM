# Mutable vs Immutable Infrastructure & Lifecycle Rules

## Mutable vs Immutable Infrastructure

| Approach | How updates work | Trade-off |
|---|---|---|
| **Mutable** | Updates existing servers in place (e.g., upgrading NGINX on running servers) | Can cause **configuration drift** (servers end up with different versions or settings) |
| **Immutable** | Replaces old servers with newly created ones using the updated config | Keeps environments consistent and makes rollbacks easier |

- Terraform fits immutable infrastructure: when an update forces replacement, it destroys the old resource first and then creates the new one (`-/+` in the plan).

## Lifecycle Rules

- Placed inside a `resource` block using a `lifecycle { ... }` block to control how Terraform updates, replaces, or protects resources.

### 1. `create_before_destroy`

- Creates the new resource before destroying the old one (`+/-` in plan; old resource shown as `deposed object`).
- Reduces downtime during replacements.
- Avoid with `local_file` when `filename` stays the same—destroying the old object deletes the new file at the same path.

```hcl
resource "local_file" "pet" {
  filename        = "/root/pets.txt"
  content         = "We love pets!"
  file_permission = "0700"

  lifecycle {
    create_before_destroy = true
  }
}
```

### 2. `prevent_destroy`

- Errors out (`Instance cannot be destroyed`) if `terraform apply` or `terraform destroy` tries to delete or replace the resource.
- To destroy it later, remove the rule or set `prevent_destroy = false` first.
- Deleting the entire `resource` block removes the rule too, so the resource gets destroyed.

```hcl
resource "random_pet" "super_pet" {
  length = var.length
  prefix = var.prefix

  lifecycle {
    prevent_destroy = true
  }
}
```

### 3. `ignore_changes`

- Ignores changes to listed attributes (or `all`) so Terraform does not revert external updates (e.g., `tags`).

```hcl
resource "aws_instance" "webserver" {
  ami           = "ami-0edab43b6fa892279"
  instance_type = "t2.micro"
  tags = {
    Name = "ProjectA-Webserver"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}
```

## Note: `keepers` in the Random Provider

- `keepers` is a map argument; changing any value in it recreates the random resource.

```hcl
resource "random_string" "string" {
  length = var.length

  keepers = {
    length = var.length   # new value = new random string
  }
}
```
