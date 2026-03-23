resource "aws_instance" "web" {
  instance_type = "t3.medium"
}

resource "aws_s3_bucket" "data" {
  bucket = "my-test-bucket"
}
