module "dev-infra" {
    source = "./infra-app"
    env = "dev"
    bucket_name = "infra-nm-app-bucket"
    instance_count = 1
    instance_type = "t3.micro"
    ec2_ami_id = "ami-02b8269d5e85954ef" # Ubuntu Server 20.04 LTS in ap-south-1
    hash_key = "StudentID"
}

module "prd-infra" {
    source = "./infra-app"
    env = "prd"
    bucket_name = "infra-nm-app-bucket"
    instance_count = 2
    instance_type = "t3.micro"
    ec2_ami_id = "ami-02b8269d5e85954ef" # Ubuntu Server 20.04 LTS in ap-south-1
    hash_key = "StudentID"
}

module "stg-infra" {
    source = "./infra-app"
    env = "stg"
    bucket_name = "infra-nm-app-bucket"
    instance_count = 1
    instance_type = "t3.micro"
    ec2_ami_id = "ami-02b8269d5e85954ef" # Ubuntu Server 20.04 LTS in ap-south-1
    hash_key = "StudentID"
}

output "dev_infra_ec2_public_ips" {
  value = module.dev-infra.ec2_public_ips
}


output "stg_infra_ec2_public_ips" {
  value = module.stg-infra.ec2_public_ips
}


output "prd_infra_ec2_public_ips" {
  value = module.prd-infra.ec2_public_ips
}
