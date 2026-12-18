provider "aws" {
  region = var.region
  default_tags {
    tags = {
      Project     = "esha-iac-lab"
      Environment = var.env
      ManagedBy   = "terraform"
    }
  }
}