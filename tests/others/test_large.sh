# 5. アイテムサイズ上限（400 KB）検証


# == OK: fixed=26, sum count = (166: 140+26)
#dd if=/dev/zero bs=1024 count=140 | tr '\0' 'a' > 140kb-payload.txt
# aws dynamodb --profile localstack put-item \
#    --table-name Users \
#    --item "{\"UserId\": {\"S\": \"largeItem\"}, \"Email\": {\"S\": \"large@example.com\"}, \"Data\": {\"S\": \"$(cat 140kb-payload.txt)\"}}"

# aws dynamodb  --profile localstack delete-item --table-name Users --key '{"UserId": {"S": "largeItem"}, "Email": {"S":"large@example.com"}}'



# == OK: fixed=26, sum count = (400: 374+26)
#dd if=/dev/zero bs=1024 count=374 | tr '\0' 'a' > 374kb-payload.txt
#aws dynamodb --profile localstack put-item \
#    --table-name Users \
#    --item "{\"UserId\": {\"S\": \"largeItem\"}, \"Email\": {\"S\": \"large@example.com\"}, \"Data\": {\"S\": \"$(cat 374kb-payload.txt)\"}}"


# == NG
dd if=/dev/zero bs=1024 count=400 | tr '\0' 'a' > 400kb-payload.txt
aws dynamodb --profile localstack put-item \
    --table-name Users \
    --item "{\"UserId\": {\"S\": \"largeItem\"}, \"Email\": {\"S\": \"large@example.com\"}, \"Data\": {\"S\": \"$(cat 400kb-payload.txt)\"}}"

