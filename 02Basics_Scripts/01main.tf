resource "aws_instance" "webserver" {
    ami = "ami-0edab"
    instance_type = "t2.micro"
}