resource "local_file" "pet"{
    filename = "/root/pet.txt"
    content = "We love pets!"
}

resource "random_pet" "my_pet"{
    prefix = "Mrs"
    separator = "."
    length = "1"
}