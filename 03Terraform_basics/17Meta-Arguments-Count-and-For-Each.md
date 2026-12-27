# Meta-Arguments: `count` and `for_each`

- **Meta-arguments** can be used inside any `resource` block to change how Terraform manages that resource.
- Examples: `depends_on`, `lifecycle`, `count`, `for_each`.

## `count`

- Creates multiple instances of a resource (`pet[0]`, `pet[1]`, `pet[2]`).
- Using a single `filename` with `count = 3` creates the same file 3 times; use a `list` variable with `count.index` for unique values.
- Use `count = length(var.filename)` to dynamically match the list size.

```hcl
variable "filename" {
  default = [
    "/root/pets.txt",
    "/root/dogs.txt",
    "/root/cats.txt"
  ]
}

resource "local_file" "pet" {
  filename = var.filename[count.index]
  count    = length(var.filename)
}
```

- **Limitation:** Resources are tracked by list index. Removing `/root/pets.txt` shifts the remaining indexes (`pet[0]` becomes `dogs.txt`, `pet[1]` becomes `cats.txt`, `pet[2]` is deleted), forcing Terraform to destroy and recreate resources unnecessarily.

## `for_each`

- Creates multiple instances from a **`map`** or **`set(string)`** (not a `list`; use `toset(var.filename)` to convert a list).
- Reference each item with `each.value` (or `each.key`).

```hcl
variable "filename" {
  type = set(string)
  default = [
    "/root/pets.txt",
    "/root/dogs.txt",
    "/root/cats.txt"
  ]
}

resource "local_file" "pet" {
  filename = each.value
  for_each = var.filename
}
```

- Resources are stored as a map keyed by value (e.g., `local_file.pet["/root/pets.txt"]`), so removing one item destroys only that resource.

## `count` vs `for_each`

| | `count` | `for_each` |
|---|---|---|
| **Input** | Whole number (often `length(...)` on a `list`) | `map` or `set(string)` |
| **Access value** | `count.index` | `each.value` / `each.key` |
| **Stored as** | List (`pet[0]`, `pet[1]`) | Map (`pet["/root/pets.txt"]`) |
| **Removing first item** | Shifts indexes; destroys and recreates other resources | Destroys only the removed resource |
