resource "local_file" "pet" {
    filename = "/root/pets.txt"
    content = "We love pets!"
}

resource "local_file" "games" {
  filename     = "/root/favorite-games"
  content  = "FIFA 21"
}