output "alb_dns" { value = aws_lb.alb.dns_name }
output "rds_endpoint" { value = aws_db_instance.db.address }
output "s3_bucket_logs" { value = aws_s3_bucket.alb_logs.bucket }
