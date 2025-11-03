terraform{
    backend "s3" {
        bucket = "my-terra-state-bucket"
        key = "eks/terraform.tfstate"
        region = "us-east-1"
        encrypt = true
        kms_key_id = "alias/my-kms-key"
        dynamodb_table = "terraform-lock"
        
    }
    
      

}