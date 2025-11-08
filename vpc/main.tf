resource "aws_vpc" "tf_vpc" {
  cidr_block = var.cidr_block
  tags = var.tags
}
resource "aws_subnet" "tf_subnet" {
    cidr_block = var.cidr_blocksubnet
    tags = var.subnettag
    vpc_id = aws_vpc.tf_vpc.id
}