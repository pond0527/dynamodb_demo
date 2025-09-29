# LocalStack Terraform Example

This project demonstrates DynamoDB + Streams -> EventBridge Pipes -> SQS -> Lambda flow on LocalStack.

## Usage

1. Start LocalStack:

```bash
docker run --rm -it -p 4566:4566 -p 4571:4571 localstack/localstack

docker run --rm -it -d \
  -p 4566:4566 -p 4510-4559:4510-4559 \
  -e SERVICES=lambda,sqs,dynamodb,iam,sts,events \
  -e DOCKER_HOST=unix:///var/run/docker.sock \
  -v /var/run/docker.sock:/var/run/docker.sock \
  localstack/localstack
```

2. Build Lambda zip:

```bash
cd lambda
./build.sh
```

3. Apply Terraform:

```bash
cd terraform
terraform init
terraform apply -auto-approve
```

4. Insert an item into DynamoDB via `awslocal` to trigger the flow:

```bash
awslocal dynamodb put-item --table-name localstack-sample-table --item '{"PK":{"S":"1"},"SK":{"S":"A"}}'
```

This should propagate through DynamoDB Stream -> EventBridge Pipe -> SQS -> Lambda.
