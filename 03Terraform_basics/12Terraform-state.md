# Terraform State

## 1. State File

`terraform.tfstate` is a file that records the complete details of the infrastructure Terraform created.

- Created on the first `terraform apply`.
- State is mandatory in Terraform.

```json
{
  "resources": [
    {
      "type": "local_file",
      "name": "pet",
      "instances": [
        {
          "attributes": {
            "id": "7e4db4fbfdbb108bdd04692602bae3e9bd1e1b68",
            "filename": "/root/pets.txt",
            "content": "I love pets!"
          },
          "dependencies": ["random_pet.my-pet"]
        }
      ]
    }
  ]
}
```

## 2. How State Is Used

On every `terraform plan` or `terraform apply`, Terraform by default:

1. Refreshes the state from the real infrastructure.
2. Compares it with the configuration files.
3. Creates an execution plan for any drift (difference).
4. Updates the state file (on `apply`).

## 3. Purpose of State

- **Mapping:** links each resource in the configuration to a real-world resource by its unique ID.
- **Metadata:** tracks dependencies, so resources are handled in the correct order.
- **Performance:** avoids checking every resource in large infrastructures.
- **Collaboration:** a shared remote state lets a team work from the same data.

State acts as the blueprint, or source of truth, of your infrastructure.

### 3.1 Skip Refresh

```bash
terraform plan --refresh=false
```

- Terraform relies only on the cached attributes in the state file.
- The execution plan is built without checking the real resources.

## 4. State Storage

| Storage | Location | Use |
|---|---|---|
| Local (default) | Configuration directory | Individual work |
| Remote | AWS S3, HashiCorp Consul, Terraform Cloud, Google Cloud Storage | Team collaboration (recommended) |

## 5. Security

- The state file contains sensitive information about your infrastructure.
- Do not store it in a Git repository.
