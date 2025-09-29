# Query ページング例
aws dynamodb \ 
    --profile localstack \
    query \
    --table-name Users \
    --key-condition-expression "UserId = :uid" \
    --expression-attribute-values '{":uid":{"S":"u1"}}' \
    --limit 3


# === 以下応答 
#    "LastEvaluatedKey": {
#        "UserId": {
#            "S": "u1"
#        },
#        "Email": {
#            "S": "u1_10@example.com"
#        }
#    }

aws dynamodb --profile localstack \
    query \
    --table-name Users \
    --key-condition-expression "UserId = :uid" \
    --expression-attribute-values '{":uid":{"S":"u1"}}' \
    --limit 99 \
    --exclusive-start-key '{"UserId":{"S": "u1"}, "Email": {"S": "u1_10@example.com"}}' # LastEvaluatedKeyの内容
