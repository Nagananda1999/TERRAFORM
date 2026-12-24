# Lab: key-generator (created in 2 steps, then destroyed)

# STEP 1: Generate a private key
resource "tls_private_key" "pvtkey" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# STEP 2: Store the private key in a file
resource "local_file" "key_details" {
  filename = "/root/key.txt"
  content  = tls_private_key.pvtkey.private_key_pem
}


# ============================================================
# STEP 1 LOGS: Generate a private key
# ============================================================
# ---------- terraform init ----------
# Initializing the backend...
# Initializing provider plugins...
# - Finding latest version of hashicorp/tls...
# - Installing hashicorp/tls v4.4.2...
# - Installed hashicorp/tls v4.4.2 (signed by HashiCorp)
# Terraform has created a lock file .terraform.lock.hcl
# Terraform has been successfully initialized!

# ---------- terraform plan ----------
#   # tls_private_key.pvtkey will be created
#   + resource "tls_private_key" "pvtkey" {
#       + algorithm                     = "RSA"
#       + ecdsa_curve                   = "P224"
#       + id                            = (known after apply)
#       + private_key_openssh           = (sensitive value)
#       + private_key_pem               = (sensitive value)
#       + private_key_pem_pkcs8         = (sensitive value)
#       + public_key_fingerprint_md5    = (known after apply)
#       + public_key_fingerprint_sha256 = (known after apply)
#       + public_key_openssh            = (known after apply)
#       + public_key_pem                = (known after apply)
#       + rsa_bits                      = 4096
#     }
#
# Plan: 1 to add, 0 to change, 0 to destroy.

# ---------- terraform apply ----------
# (same plan as above)
#   Enter a value: yes
#
# tls_private_key.pvtkey: Creating...
# tls_private_key.pvtkey: Creation complete after 1s [id=088e18d9aef40943e32169b60fe2d57e1bcf3ebb]
#
# Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

# ---------- terraform show ----------
# # tls_private_key.pvtkey:
# resource "tls_private_key" "pvtkey" {
#     algorithm                     = "RSA"
#     ecdsa_curve                   = "P224"
#     id                            = "088e18d9aef40943e32169b60fe2d57e1bcf3ebb"
#     private_key_openssh           = (sensitive value)
#     private_key_pem               = (sensitive value)
#     private_key_pem_pkcs8         = (sensitive value)
#     public_key_fingerprint_md5    = "8f:26:96:2a:b7:91:43:f2:4c:2f:64:e7:ee:ea:1c:b0"
#     public_key_fingerprint_sha256 = "SHA256:2vPIIBLlaerPVx8kTZbAK+Xeis7Hj0MSVwDZnOFA0ak"
#     public_key_openssh            = <<-EOT
#         ssh-rsa AAAAB3NzaC1yc2E... (trimmed)
#     EOT
#     public_key_pem                = <<-EOT
#         -----BEGIN PUBLIC KEY-----
#         ... (trimmed)
#         -----END PUBLIC KEY-----
#     EOT
#     rsa_bits                      = 4096
# }


# ============================================================
# STEP 2 LOGS: Store the private key in a file
# ============================================================
# ---------- terraform init ----------
# Initializing the backend...
# Initializing provider plugins...
# - Reusing previous version of hashicorp/tls from the dependency lock file
# - Finding latest version of hashicorp/local...
# - Installing hashicorp/local v2.9.1...
# - Installed hashicorp/local v2.9.1 (signed by HashiCorp)
# - Using previously-installed hashicorp/tls v4.4.2
# Terraform has been successfully initialized!

# ---------- terraform plan ----------
# tls_private_key.pvtkey: Refreshing state... [id=088e18d9aef40943e32169b60fe2d57e1bcf3ebb]
#
#   # local_file.key_details will be created
#   + resource "local_file" "key_details" {
#       + content              = (sensitive value)
#       + content_base64sha256 = (known after apply)
#       + content_base64sha512 = (known after apply)
#       + content_md5          = (known after apply)
#       + content_sha1         = (known after apply)
#       + content_sha256       = (known after apply)
#       + content_sha512       = (known after apply)
#       + directory_permission = "0777"
#       + file_permission      = "0777"
#       + filename             = "/root/key.txt"
#       + id                   = (known after apply)
#     }
#
# Plan: 1 to add, 0 to change, 0 to destroy.

# ---------- terraform apply ----------
# (same plan as above)
#   Enter a value: yes
#
# local_file.key_details: Creating...
# local_file.key_details: Creation complete after 0s [id=d8fb8224323f41dfb5d989f3d32d9ad01b0ea1cd]
#
# Apply complete! Resources: 1 added, 0 changed, 0 destroyed.


# ============================================================
# STEP 3 LOGS: Destroy the resources
# ============================================================
# ---------- terraform destroy ----------
# tls_private_key.pvtkey: Refreshing state... [id=088e18d9aef40943e32169b60fe2d57e1bcf3ebb]
# local_file.key_details: Refreshing state... [id=d8fb8224323f41dfb5d989f3d32d9ad01b0ea1cd]
#
#   # local_file.key_details will be destroyed
#   - resource "local_file" "key_details" {
#       - content              = (sensitive value) -> null
#       - content_base64sha256 = "MLYFrDR5MqykBieenAVQac5UDSfWVUV4wom5uTJ6NSw=" -> null
#       - content_base64sha512 = "dTCIsVaKhMKbZTT1... (trimmed)" -> null
#       - content_md5          = "5cc003d365e4b2369af697bf38864f19" -> null
#       - content_sha1         = "d8fb8224323f41dfb5d989f3d32d9ad01b0ea1cd" -> null
#       - content_sha256       = "30b605ac347932aca406279e9c055069ce540d27d6554578c289b9b9327a352c" -> null
#       - content_sha512       = "753088b1568a84c2... (trimmed)" -> null
#       - directory_permission = "0777" -> null
#       - file_permission      = "0777" -> null
#       - filename             = "/root/key.txt" -> null
#       - id                   = "d8fb8224323f41dfb5d989f3d32d9ad01b0ea1cd" -> null
#     }
#
#   # tls_private_key.pvtkey will be destroyed
#   - resource "tls_private_key" "pvtkey" {
#       - algorithm                     = "RSA" -> null
#       - ecdsa_curve                   = "P224" -> null
#       - id                            = "088e18d9aef40943e32169b60fe2d57e1bcf3ebb" -> null
#       - private_key_openssh           = (sensitive value) -> null
#       - private_key_pem               = (sensitive value) -> null
#       - private_key_pem_pkcs8         = (sensitive value) -> null
#       - public_key_fingerprint_md5    = "8f:26:96:2a:b7:91:43:f2:4c:2f:64:e7:ee:ea:1c:b0" -> null
#       - public_key_fingerprint_sha256 = "SHA256:2vPIIBLlaerPVx8kTZbAK+Xeis7Hj0MSVwDZnOFA0ak" -> null
#       - public_key_openssh            = (trimmed) -> null
#       - public_key_pem                = (trimmed) -> null
#       - rsa_bits                      = 4096 -> null
#     }
#
# Plan: 0 to add, 0 to change, 2 to destroy.
#   Enter a value: yes
#
# local_file.key_details: Destroying... [id=d8fb8224323f41dfb5d989f3d32d9ad01b0ea1cd]
# local_file.key_details: Destruction complete after 0s
# tls_private_key.pvtkey: Destroying... [id=088e18d9aef40943e32169b60fe2d57e1bcf3ebb]
# tls_private_key.pvtkey: Destruction complete after 0s
#
# Destroy complete! Resources: 2 destroyed.
