terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "2.5.3"
    }
  }
}
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = "${local.name}-vpc"
  cidr = var.vpc_cidr
  azs  = local.azs

  public_subnets  = [for k, v in local.azs : cidrsubnet(var.vpc_cidr, 6, k)]

  default_security_group_name = local.sg
  enable_vpn_gateway          = true
  
  tags = {
    Terraform   = "true"
    Environment = "dev"
    Wazuh       = "test"
  }
}

module "key_pair" {
  source  = "terraform-aws-modules/key-pair/aws"
  version = "~> 2.0"

  key_name           = "deployer-one"
  create_private_key = true

  tags = {
    Terraform   = "true"
    Environment = "dev"
    Wazuh       = "test"
  }
}

resource "local_file" "pem_file" {
  filename = "./${module.key_pair.key_pair_name}.pem"
  content = module.key_pair.private_key_pem
}

module "ec2_instance" {
  for_each = var.machines
  source   = "terraform-aws-modules/ec2-instance/aws"
  version  = "~> 6.0"

  name = "${local.name}-${each.key}-instance"
  ami  = each.value.ami_id

  instance_type = "t3.large"
  key_name      = module.key_pair.key_pair_name
  monitoring    = false
  subnet_id     = module.vpc.public_subnets[0]

  security_group_vpc_id        = module.vpc.vpc_id
  create_iam_instance_profile  = true
  associate_public_ip_address  = true
  security_group_ingress_rules = try(each.value.ingress_rules, null)

  root_block_device = {
    encrypted  = true
    type       = "gp3"
    throughput = 200
    size       = 100
  }

  region            = var.region
  availability_zone = module.vpc.azs[0]

  tags = {
    Terraform   = "true"
    Environment = "dev"
    Wazuh       = "test"
  }
}
