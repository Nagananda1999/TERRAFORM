# Input Variables

## 1. Variable Block

```hcl
variable "variable_name" {
  default = value
}
```

Use a variable as `var.<name>`:

```hcl
variable "filename" {
  default = "/root/pets.txt"
}

variable "content" {
  default = "We love pets!"
}

resource "local_file" "pet" {
  filename = var.filename
  content  = var.content
}
```

## 2. Arguments

| Argument | Required | Purpose |
|---|---|---|
| `default` | No | Value used when no other value is given |
| `type` | No | Enforces the value type (`any` by default) |
| `description` | No | Explains the variable |

## 3. Variable Types

| Type | Holds |
|---|---|
| `string`, `number`, `bool` | A single value |
| `any` | Any type (default) |
| `list` | Ordered values, accessed by index |
| `map` | Key-value pairs |
| `set` | Like a list, but no duplicates |
| `object` | Named attributes of different types |
| `tuple` | Like a list, but with mixed types |

### 3.1 List

An ordered collection of values, accessed by index (starting at 0).

```hcl
variable "prefix" {
  default = ["Mrs", "Mr", "Sir"]
  type    = list(string)   # or just: list
}

resource "random_pet" "my_pet" {
  prefix = var.prefix[0]   # Mrs
}
```

### 3.2 Map

A collection of key-value pairs, accessed by key.

```hcl
variable "file-content" {
  type = map(string)       # or just: map
  default = {
    "statement1" = "hello"
    "statement2" = "Hi"
  }
}

resource "local_file" "my-pet" {
  filename = "/root/greet.txt"
  content  = var.file-content["statement2"]   # keys are case-sensitive
}
```

### 3.3 Set

A collection of unique values; duplicates are not allowed.

```hcl
variable "fruit" {
  default = ["apple", "banana"]
  type    = set(string)
}
```

### 3.4 Object

A group of named attributes, each with its own type.

```hcl
variable "bella" {
  type = object({
    name         = string
    color        = string
    age          = number
    food         = list(string)
    favorite_pet = bool
  })
  default = {
    name         = "bello"
    color        = "brown"
    age          = 7
    food         = ["fish", "chicken", "turkey"]
    favorite_pet = true
  }
}
```

### 3.5 Tuple

A fixed-length ordered list where each element has its own type.

```hcl
variable "kitty" {
  type    = tuple([string, number, bool])
  default = ["cat", 7, true]
}
```

- An extra element or a wrong type gives an error.

## 4. Ways to Pass Values

`default` is optional. If no value is given, Terraform asks for it (interactive mode).

| Method | Example |
|---|---|
| Command-line flag | `terraform apply -var "filename=/root/pets.txt"` |
| Environment variable | `export TF_VAR_filename="/root/pets.txt"` |
| Variable definition file | `terraform apply -var-file variables.tfvars` |

## 5. Variable Definition Files

```hcl
# terraform.tfvars
filename = "/root/pets.txt"
content  = "We love pets!"
```

| File name | Loaded |
|---|---|
| `terraform.tfvars`, `terraform.tfvars.json` | Automatically |
| `*.auto.tfvars`, `*.auto.tfvars.json` | Automatically |
| Any other name | Only with `-var-file` |

## 6. Variable Definition Precedence

A higher number overrides a lower one.

1. Environment variables (`TF_VAR_`)
2. `terraform.tfvars`
3. `*.auto.tfvars` (alphabetical order)
4. `-var` or `-var-file` (highest)
