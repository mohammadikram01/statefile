module "server" {
  source = "./server"
  ami = "ami-0157af9aea2eef346"
  instance_type = "t2.nano"
  servertag ={
    Name = "big4"
  }

}
module "tf_s3" {
  source = "./s3"
  bucket = "bucket002ikku"
  region = "us-east-1"
}
module "vpc_subnet" {
  source = "./vpc"
  cidr_block = "10.0.0.0/16"
  cidr_blocksubnet = "10.0.0.0/24"
  subnettag ={
    Name = "subnetby"
  } 
  tags = {
    Name = "vpcby"
  }
}