# Provider Version Constraints

- Without a version constraint, `terraform init` downloads the latest provider version, which may introduce breaking changes.
- Use a `terraform { required_providers { ... } }` block to pin or restrict the provider version.
- Check the provider's documentation on the Terraform Registry for the exact `source` and `version` syntax.

```hcl
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "1.4.0"
    }
  }
}
```

## Constraint Operators

| Operator | Example | Meaning |
|---|---|---|
| `=` (or omitted) | `"1.4.0"` | Exact version `1.4.0` |
| `!=` | `"!= 2.0.0"` | Any version except `2.0.0` |
| `>`, `>=`, `<`, `<=` | `"<= 2.0.0"` | Version comparison |
| `~>` (pessimistic) | `"~> 1.2"` | Allows only the rightmost digit to increment (e.g., `1.2` to `< 2.0`; `"~> 1.2.0"` allows `1.2.x`) |
| Combined (comma-separated) | `"> 1.2.0, < 2.0.0, != 1.4.0"` | Must satisfy all listed constraints |

> Note: `version != "2.0.0"` is not valid HCL. The operator must go inside the string: `version = "!= 2.0.0"`.

## Combined Constraint Example

```hcl
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "> 1.2.0, < 2.0.0, != 1.4.0"
    }
  }
}
```

- Terraform installs `hashicorp/local` v1.3.0 (latest version matching all three conditions).
