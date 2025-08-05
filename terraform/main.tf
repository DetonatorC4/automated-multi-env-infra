module "dev-infra" {
  source               = "./app-infra"
  env                  = "dev"
  bucket_name          = "c4-bucket"
  instance_count       = 2
  instance_type        = "t2.micro"
  instance_volume_size = 10
}

module "test-infra" {
  source               = "./app-infra"
  env                  = "test"
  bucket_name          = "c4-bucket"
  instance_count       = 2
  instance_type        = "t2.micro"
  instance_volume_size = 15
}

module "prod-infra" {
  source               = "./app-infra"
  env                  = "prod"
  bucket_name          = "c4-bucket"
  instance_count       = 3
  instance_type        = "t2.micro"
  instance_volume_size = 20
}

output "dev_infra_public_ips" {
  value = module.dev-infra.ec2_public_ips
}

output "test_infra_public_ips" {
  value = module.test-infra.ec2_public_ips
}

output "prod_infra_public_ips" {
  value = module.prod-infra.ec2_public_ips
}
