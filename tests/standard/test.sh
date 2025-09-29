# 基本テーブル作成例
aws --profile localstack dynamodb create-table \
    --table-name Users \
    --attribute-definitions \
        AttributeName=UserId,AttributeType=S \
        AttributeName=Email,AttributeType=S \
    --key-schema \
        AttributeName=UserId,KeyType=HASH \
        AttributeName=Email,KeyType=RANGE \
    --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5

# 確認
aws --profile localstack dynamodb list-tables
aws --profile localstack dynamodb describe-table --table-name Users

# 基本 CRUD 操作

# putitem
aws --profile localstack dynamodb put-item \
    --table-name Users \
    --item '{"UserId": {"S": "u1"}, "Name": {"S": "Tetsu"}, "Email": {"S": "tetsu@example.com"}}'

# Getitem
aws --profile localstack dynamodb get-item \
    --table-name Users \
    --key '{"UserId": {"S": "u1"}, "Email": {"S": "tetsu@example.com"}}'


# Query（パーティションキー指定）
aws dynamodb --profile localstack query \
    --table-name Users \
    --key-condition-expression "UserId = :uid" \
    --expression-attribute-values '{":uid":{"S":"u1"}}'


# Scan
aws dynamodb --profile localstack scan --table-name Users
