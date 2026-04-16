#create s3 bucket
resource "aws_s3_bucket" "s3" {
  bucket = var.bucket-name

}

#enable bucket versioninh
resource "aws_s3_bucket_versioning" "version" {
  bucket = aws_s3_bucket.s3.id
  versioning_configuration {
    status = "Enabled"
  }
}

#create dynamodb
resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name           = "terraform-lock"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID" #primary key

  attribute {
    name = "LockID"
    type = "S" #string
  }
}