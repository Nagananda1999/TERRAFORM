# Providers and Configuration Directory

## Providers

- A provider is a plugin that lets Terraform talk to a platform, such as a cloud.
- Providers are available in the [Terraform Registry](https://registry.terraform.io).
- `terraform init` installs them in `.terraform/plugins` (`.terraform/providers` in newer versions).

| Tier | Maintained By | Examples |
|---|---|---|
| Official | HashiCorp | AWS, Azure, GCP |
| Verified (Partner) | Approved third-party companies | BIG-IP, Heroku, DigitalOcean |
| Community | Individual contributors | — |

> ❓ Clarify: Your notes say "Partner", but the course says "Verified". The current Registry uses "Partner".

### Source Address

`registry.terraform.io/hashicorp/local` = hostname / namespace / type

- `~> 2.0.0` allows any `2.0.x` version.
- Without a version constraint, the latest version is installed.
- Reference: [HashiCorp providers](https://registry.terraform.io/namespaces/hashicorp)

## Configuration Directory

- Terraform reads all `.tf` files in the directory.
- One file can hold multiple resource blocks.

| File | Purpose |
|---|---|
| `main.tf` | Resources |
| `variables.tf` | Variables |
| `outputs.tf` | Outputs |
| `provider.tf` | Provider definition |

## Multiple Providers

Run `terraform init` again after adding a resource from a new provider.

```hcl
resource "local_file" "pet" {
  filename = "/root/pets.txt"
  content  = "We love pets!"
}

resource "random_pet" "my-pet" {
  prefix    = "Mrs"
  separator = "."
  length    = "1"
}
```
