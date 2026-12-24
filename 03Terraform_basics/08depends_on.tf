# Lab: explicit-dependency
# "whale" depends on "krill", so "krill" is created first.

resource "local_file" "whale" {
  filename   = "/root/whale"
  content    = "whale"
  depends_on = [local_file.krill]
}

resource "local_file" "krill" {
  filename = "/root/krill"
  content  = "krill"
}

# ---------- terraform init ----------
# Initializing the backend...
# Initializing provider plugins...
# - Finding latest version of hashicorp/local...
# - Installing hashicorp/local v2.9.1...
# - Installed hashicorp/local v2.9.1 (signed by HashiCorp)
# Terraform has created a lock file .terraform.lock.hcl
# Terraform has been successfully initialized!

# ---------- terraform plan ----------
#   # local_file.krill will be created
#   + resource "local_file" "krill" {
#       + content              = "krill"
#       + content_base64sha256 = (known after apply)
#       + content_base64sha512 = (known after apply)
#       + content_md5          = (known after apply)
#       + content_sha1         = (known after apply)
#       + content_sha256       = (known after apply)
#       + content_sha512       = (known after apply)
#       + directory_permission = "0777"
#       + file_permission      = "0777"
#       + filename             = "/root/krill"
#       + id                   = (known after apply)
#     }
#
#   # local_file.whale will be created
#   + resource "local_file" "whale" {
#       + content              = "whale"
#       + content_base64sha256 = (known after apply)
#       + content_base64sha512 = (known after apply)
#       + content_md5          = (known after apply)
#       + content_sha1         = (known after apply)
#       + content_sha256       = (known after apply)
#       + content_sha512       = (known after apply)
#       + directory_permission = "0777"
#       + file_permission      = "0777"
#       + filename             = "/root/whale"
#       + id                   = (known after apply)
#     }
#
# Plan: 2 to add, 0 to change, 0 to destroy.

# ---------- terraform apply ----------
# (same plan as above)
#   Enter a value: yes
#
# local_file.krill: Creating...
# local_file.krill: Creation complete after 0s [id=893a03dee4098efabc1d4a97a2fd6cc568ff731c]
# local_file.whale: Creating...
# local_file.whale: Creation complete after 0s [id=1769e230f7885e9153bb0e4fe515ee1d08fdab0b]
#
# Apply complete! Resources: 2 added, 0 changed, 0 destroyed.
