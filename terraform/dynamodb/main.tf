resource "aws_dynamodb_table" "todos" {
  name         = "my-todo-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}
