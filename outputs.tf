# outputs.tf
# Xuất thông tin hạ tầng mạng & bảo mật

output "vpc_id" {
  description = "ID của VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR block của VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "Danh sách Public Subnet IDs (Web Tier)"
  value       = aws_subnet.public[*].id
}

output "private_app_subnet_ids" {
  description = "Danh sách Private App Subnet IDs (App Tier)"
  value       = aws_subnet.private_app[*].id
}

output "private_db_subnet_ids" {
  description = "Danh sách Private DB Subnet IDs (DB Tier)"
  value       = aws_subnet.private_db[*].id
}

output "nat_gateway_id" {
  description = "ID của NAT Gateway"
  value       = aws_nat_gateway.nat.id
}

output "security_group_ids" {
  description = "IDs của các Security Groups"
  value = {
    external_lb = aws_security_group.ext_lb_sg.id
    web_server  = aws_security_group.web_sg.id
    internal_lb = aws_security_group.int_lb_sg.id
    app_server  = aws_security_group.app_sg.id
    database    = aws_security_group.db_sg.id
  }
}

output "s3_code_bucket" {
  description = "S3 Bucket lưu source code"
  value       = aws_s3_bucket.code_bucket.bucket
}

output "s3_flow_logs_bucket" {
  description = "S3 Bucket lưu VPC Flow Logs"
  value       = aws_s3_bucket.vpc_flow_logs.bucket
}

output "iam_role_ec2" {
  description = "IAM Role cho EC2"
  value       = aws_iam_role.ec2_role.name
}
