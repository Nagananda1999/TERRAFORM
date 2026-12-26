# Data Sources

- Allow Terraform to read attributes of resources created outside its control (e.g., manually provisioned infrastructure or files created by scripts).
- Use the `data "<type>" "<name>"` block syntax; works with any valid provider and data source type.
- Required arguments depend on the data source type—check the provider documentation on the Terraform Registry.
- Reference returned values using `data.<type>.<name>.<attribute>`.

```hcl
data "local_file" "dog" {
  filename = "/root/dogs.txt"
}

resource "local_file" "pet" {
  filename = "/root/pets.txt"
  content  = data.local_file.dog.content
}
```

## Resources vs Data Sources

| | Resource | Data Source |
|---|---|---|
| **Keyword** | `resource` | `data` |
| **Action** | Creates, updates, and destroys infrastructure | Only reads infrastructure |
| **Also called** | Managed Resources | Data Resources |
