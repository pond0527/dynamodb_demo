# 3. トランザクション操作

# putitem
aws --profile localstack dynamodb put-item \
    --table-name Users \
    --item '{"UserId": {"S": "u2"}, "Name": {"S": "Ko"}, "Email": {"S": "ko@example.com"}}'

aws dynamodb --profile localstack transact-write-items \
    --transact-items '[
        {
            "Put": {
                "TableName": "Users",
                "Item": {"UserId": {"S": "u3"}, "Email": {"S":"u3@example.com"}, "Name": {"S": "Alice"}}
            }
        },
        {
            "Update": {
                "TableName": "Users",
                "Key": {"UserId": {"S": "u2"}, "Email":{"S":"ko@example.com"}},
                "UpdateExpression": "SET #N = :n",
                "ExpressionAttributeNames": {"#N": "Name"},
                "ExpressionAttributeValues": {":n":{"S":"Ko Updated"}}
            }
        }
    ]'
