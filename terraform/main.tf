#resource "aws_dynamodb_table" "sample" {
#  name           = "sample-table"
#  billing_mode   = "PAY_PER_REQUEST"
#  hash_key       = "TestId"
#  range_key      = "Note"
#  #stream_enabled = true
#  #stream_view_type = "NEW_AND_OLD_IMAGES"
#
#  attribute {
#    name = "TestId"
#    type = "S"
#  }
#
#  attribute {
#    name = "Note"
#    type = "S"
#  }
#}

resource "aws_sqs_queue" "pipe_target" {
  name = "localstack-pipe-target-queue"
}

data "aws_iam_policy_document" "pipe_assume_role" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["pipes.amazonaws.com", "events.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "pipe_role" {
  name               = "localstack_pipe_role"
  assume_role_policy = data.aws_iam_policy_document.pipe_assume_role.json
}

resource "aws_iam_role_policy" "pipe_policy" {
  name = "localstack_pipe_policy"
  role = aws_iam_role.pipe_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "dynamodb:DescribeStream",
          "dynamodb:GetRecords",
          "dynamodb:GetShardIterator",
          "dynamodb:ListStreams"
        ]
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "sqs:SendMessage",
          "sqs:ReceiveMessage",
          "sqs:DeleteMessage",
          "sqs:GetQueueAttributes"
        ]
        Resource = aws_sqs_queue.pipe_target.arn
      }
    ]
  })
}

#resource "aws_eventbridge_pipe" "ddb_to_sqs" {
#  name = "local-ddb-stream-to-sqs-pipe"
#
#  role_arn = aws_iam_role.pipe_role.arn
#
#  source = aws_dynamodb_table.sample.stream_arn
#  target = aws_sqs_queue.pipe_target.arn
#}

#resource "aws_pipes_pipe" "ddb_to_sqs" {
#  name     = "local-ddb-stream-to-sqs-pipe"
#  role_arn = aws_iam_role.pipe_role.arn
#
#  source = aws_dynamodb_table.sample.stream_arn
#  target = aws_sqs_queue.pipe_target.arn
#
#  source_parameters {
#    dynamodb_stream_parameters {
#      batch_size        = 1
#      starting_position = "LATEST"
#    }
#  }
#
  # （任意）ターゲット側のパラメータ設定
  # target_parameters {
  #   sqs_queue_parameters {
  #     message_deduplication_id = "..."
  #     message_group_id         = "..."
  #   }
  #   input_template = jsonencode({
  #     some = "<$.dynamodb.NewImage.PK.S>"
  #   })
  # }
#}

data "aws_iam_policy_document" "lambda_assume" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "lambda_role" {
  name               = "localstack_lambda_role"
  assume_role_policy = data.aws_iam_policy_document.lambda_assume.json
}

resource "aws_iam_role_policy" "lambda_policy" {
  name = "localstack_lambda_basic_policy"
  role = aws_iam_role.lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "sqs:ReceiveMessage",
          "sqs:DeleteMessage",
          "sqs:GetQueueAttributes",
          "sqs:ChangeMessageVisibility"
        ]
        Resource = aws_sqs_queue.pipe_target.arn
      }
    ]
  })
}

resource "aws_lambda_function" "processor" {
  function_name = "localstack_sqs_processor"
  filename      = var.lambda_zip_path
  handler       = "handler.lambda_handler"
  runtime       = "python3.11"
  role          = aws_iam_role.lambda_role.arn
  source_code_hash = filebase64sha256(var.lambda_zip_path)
}

resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowEventBridgeInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.processor.function_name
  principal     = "sqs.amazonaws.com"
  source_arn    = aws_sqs_queue.pipe_target.arn
}

resource "aws_lambda_event_source_mapping" "sqs_to_lambda" {
  event_source_arn  = aws_sqs_queue.pipe_target.arn
  function_name     = aws_lambda_function.processor.arn
  batch_size        = 10
  enabled           = true
}
