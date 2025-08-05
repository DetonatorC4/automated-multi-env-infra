resource "aws_dynamodb_table" "db_table" {
  name         = "${var.env}-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "UserId"

  attribute {
    name = "UserId"
    type = "S"
  }

  tags = {
    Name        = "${var.env}-table"
    Environment = "${var.env}"
  }
}
