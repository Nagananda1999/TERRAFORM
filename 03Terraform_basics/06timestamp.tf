# Lab: project-chronos
# The file content uses the ID of time_static (implicit dependency).

resource "time_static" "time_static" {
}

resource "local_file" "time" {
  filename = "/root/time.txt"
  content  = "Time stamp of this file is ${time_static.time_static.id}"
}

# ---------- terraform plan ----------
#   # local_file.time will be created
#   + resource "local_file" "time" {
#       + content              = (known after apply)
#       + content_base64sha256 = (known after apply)
#       + content_base64sha512 = (known after apply)
#       + content_md5          = (known after apply)
#       + content_sha1         = (known after apply)
#       + content_sha256       = (known after apply)
#       + content_sha512       = (known after apply)
#       + directory_permission = "0777"
#       + file_permission      = "0777"
#       + filename             = "/root/time.txt"
#       + id                   = (known after apply)
#     }
#
#   # time_static.time_static will be created
#   + resource "time_static" "time_static" {
#       + day     = (known after apply)
#       + hour    = (known after apply)
#       + id      = (known after apply)
#       + minute  = (known after apply)
#       + month   = (known after apply)
#       + rfc3339 = (known after apply)
#       + second  = (known after apply)
#       + unix    = (known after apply)
#       + year    = (known after apply)
#     }
#
# Plan: 2 to add, 0 to change, 0 to destroy.

# ---------- terraform apply ----------
# (same plan as above)
#   Enter a value: yes
#
# time_static.time_static: Creating...
# time_static.time_static: Creation complete after 0s [id=2026-12-24T15:31:32Z]
# local_file.time: Creating...
# local_file.time: Creation complete after 0s [id=eaf46d4c6238a35b98b78ed31aca06287c2e4b78]
#
# Apply complete! Resources: 2 added, 0 changed, 0 destroyed.

# ---------- terraform show ----------
# # local_file.time:
# resource "local_file" "time" {
#     content              = "Time stamp of this file is 2026-12-24T15:31:32Z"
#     content_base64sha256 = "lzXF6pHIkuAQQ6egd9cKtqEg2rU5fdh+GLYvoJUQSpQ="
#     content_base64sha512 = "YHYl4Ku/2bQ/SHvF... (trimmed)"
#     content_md5          = "02a97edbc9cd02c76a3bdfb2a185c0c1"
#     content_sha1         = "eaf46d4c6238a35b98b78ed31aca06287c2e4b78"
#     content_sha256       = "9735c5ea91c892e01043a7a077d70ab6a120dab5397dd87e18b62fa095104a94"
#     content_sha512       = "607625e0abbfd9b4... (trimmed)"
#     directory_permission = "0777"
#     file_permission      = "0777"
#     filename             = "/root/time.txt"
#     id                   = "eaf46d4c6238a35b98b78ed31aca06287c2e4b78"
# }
#
# # time_static.time_static:
# resource "time_static" "time_static" {
#     day     = 24
#     hour    = 15
#     id      = "2026-12-24T15:31:32Z"
#     minute  = 31
#     month   = 12
#     rfc3339 = "2026-12-24T15:31:32Z"
#     second  = 32
#     unix    = 1798126292
#     year    = 2026
# }
