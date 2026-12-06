output "ec2_instance_id" {
  description = "ID of the created EC2 instance."
  value       = aws_instance.basic.id
}

output "ec2_private_ip" {
  description = "Private IP address of the EC2 instance."
  value       = aws_instance.basic.private_ip
}

output "s3_bucket_name" {
  description = "Name of the created S3 bucket."
  value       = aws_s3_bucket.basic.id
}