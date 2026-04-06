terraform {
  backend "s3" {
    bucket         = "anastasiia-tf-mlops"
    key            = "eks-vpc-cluster/root-new/terraform.tfstate"
    region         = "eu-north-1"
    encrypt        = true
    profile        = "default"
  }
}