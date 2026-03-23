resource "aws_instance" "web" {
  instance_type = "t3.medium"
}

resource "aws_s3_bucket" "data" {
  bucket = "my-test-bucket"
}

resource "aws_db_instance" "database" {
  instance_class = "db.t3.small"
  allocated_storage = 20
  engine = "postgres"
}
