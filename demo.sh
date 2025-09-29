awslocal sqs send-message \
  --queue-url http://localhost:4566/000000000000/localstack-pipe-target-queue \
  --message-body "Hello from LocalStack"


awslocal dynamodb create-table \
  --table-name sample-table \
  --billing-mode PAY_PER_REQUEST \
  --attribute-definitions AttributeName=PK,AttributeType=S \
  --key-schema AttributeName=PK,KeyType=HASH
