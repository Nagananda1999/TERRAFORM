# Terraform Commands

## 1. Core Workflow

```bash
terraform init       # initialize the directory and download providers
terraform plan       # preview the changes
terraform apply      # create or update the infrastructure
terraform destroy    # delete the infrastructure

terraform apply -auto-approve    # apply without the "yes" confirmation prompt
```

## 2. Validate and Format

- `terraform validate`: checks configuration syntax without running a plan or applying changes.
- `terraform fmt`: formats configuration files into a consistent, readable style.

```bash
$ terraform validate
Error: Unsupported argument
An argument named "file_permissions" is not expected here. Did you mean "file_permission"?
```

## 3. Inspect

### 3.1 Show

```bash
terraform show          # details of the current state
terraform show -json    # same, in JSON format
```

### 3.2 Providers

```bash
terraform providers                          # list providers used by the configuration
terraform providers mirror /root/terraform   # copy provider plugins to a local directory
```

### 3.3 Output

```bash
terraform output              # all output values
terraform output <variable>   # one output value
```

## 4. Refresh State

Updates the state to match real-world infrastructure, without changing the resources.

```bash
terraform apply -refresh-only
```

- `terraform refresh` does the same, but is deprecated; use `-refresh-only`.

## 5. Dependency Graph

`terraform graph` shows resource dependencies in DOT format. Graphviz turns it into an image.

```bash
apt install graphviz -y
terraform graph | dot -Tsvg > graph.svg
```
