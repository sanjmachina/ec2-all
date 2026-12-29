#Define aws provider for terraform
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }

    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

#required_provides - used to declare the providers that are required for the configuration. In this case, we are specifying that we need the AWS provider from HashiCorp, and we are specifying a version constraint of "~> 5.0", which means any version in the 5.x series is acceptable.
#aws - This is the name of the provider we are using, which is the AWS provider for Terraform. It allows us to interact with AWS services and resources.
#source - This specifies the source of the provider, which is "hashicorp/aws". It tells Terraform where to find the provider plugin.
#hashicorp/aws - This is the namespace and name of the provider. "hashicorp" is the organization that maintains the provider, and "aws" is the name of the provider itself.
#version - This specifies the version constraint for the provider. In this case, we are allowing any version in the 5.x series, which means that Terraform will use the latest compatible version of the AWS provider that is available.