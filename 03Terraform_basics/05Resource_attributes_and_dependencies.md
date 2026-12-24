# Resource Attributes and Dependencies

##  Resource Attributes

An attribute is a value exposed by a resource, used to pass the output of one resource as input to another.

Syntax: `${resource_type.resource_name.attribute}`

```hcl
resource "local_file" "pet" {
  filename = "/root/pet.txt"
  content  = "My favorite pet is ${random_pet.my_pet.id}"
}

resource "random_pet" "my_pet" {
  prefix    = "Mrs"
  separator = "."
  length    = "1"
}
```

##  Resource Dependencies

A dependency means one resource must be created before another.

| Type | How it is set | Use when |
|---|---|---|
| Implicit | Terraform figures it out from a reference | A resource uses another's attribute |
| Explicit | You add `depends_on` | A resource relies on another without referencing it |

### 2.1 Implicit Dependency

The example in section 1 is implicit: `random_pet.my_pet` is created first, then `local_file.pet`.

### 2.2 Explicit Dependency

```hcl
resource "local_file" "pet" {
  filename   = "/root/pet.txt"
  content    = "My favorite pet is Mr.Cat"   # no reference
  depends_on = [
    random_pet.my_pet
  ]
}
```

