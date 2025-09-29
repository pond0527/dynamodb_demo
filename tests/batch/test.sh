# 4. バッチ書き込み

aws dynamodb --profile localstack batch-write-item \
    --request-items '{
        "Users": [
            {"PutRequest": {"Item": {"UserId": {"S":"u4"}, "Email":{"S":"u4@example.com"}, "Name":{"S":"Bob"}}}},
            {"PutRequest": {"Item": {"UserId": {"S":"u5"}, "Email":{"S":"u5@example.com"}, "Name":{"S":"Carol"}}}}
        ]
    }'

