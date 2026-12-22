resource "local_sensitive_file" "games" {
  filename = "/root/favorite-games"
  content  = "FIFA 21"
}

resource "local_sensitive_file" "games" {
  filename       = "/root/favorite-games"
  content_base64 = base64encode("FIFA 21")
}