resource "aws_instance" "web" {
  instance_type = "t3.medium"
  ami           = "ami-0c55b159cbfafe1f0"
  
  tags = {
    Name        = "WebServer"
    Environment = "Development"
  }
}

resource "aws_instance" "app" {
  instance_type = "t3.large"
  ami           = "ami-0c55b159cbfafe1f0"
  
  tags = {
    Name        = "AppServer"
    Environment = "Development"
  }
}

resource "aws_s3_bucket" "data" {
  bucket = "my-test-bucket"
  
  tags = {
    Name        = "DataBucket"
    Environment = "Development"
  }
}

resource "aws_s3_bucket" "logs" {
  bucket = "my-logs-bucket"
  
  tags = {
    Name        = "LogsBucket"
    Environment = "Development"
  }
}

resource "aws_db_instance" "database" {
  instance_class    = "db.t3.small"
  allocated_storage = 20
  engine            = "postgres"
  engine_version    = "14.7"
  username          = "admin"
  
  tags = {
    Name        = "PrimaryDB"
    Environment = "Development"
  }
}

resource "aws_elasticache_cluster" "redis" {
  cluster_id           = "my-redis-cluster"
  engine               = "redis"
  node_type            = "cache.t3.micro"
  num_cache_nodes      = 1
  parameter_group_name = "default.redis7"
  
  tags = {
    Name        = "RedisCache"
    Environment = "Development"
  }
}

resource "aws_lb" "main" {
  name               = "main-lb"
  internal           = false
  load_balancer_type = "application"
  
  tags = {
    Name        = "MainLoadBalancer"
    Environment = "Development"
  }
}

resource "aws_ebs_volume" "data" {
  availability_zone = "us-east-1a"
  size              = 100
  type              = "gp3"
  
  tags = {
    Name        = "DataVolume"
    Environment = "Development"
  }
}

