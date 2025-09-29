output "sqs_queue_url" {
  value = aws_sqs_queue.pipe_target.id
}
