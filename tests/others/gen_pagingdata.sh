# u1_1@example.com ～ u1_10@example.com の Email
for i in $(seq 1 100); do
  aws dynamodb --profile localstack \
      put-item \
      --table-name Users \
      --item "{\"UserId\": {\"S\": \"u1\"}, \"Email\": {\"S\": \"u1_$i@example.com\"}, \"Name\": {\"S\": \"User$i\"}}"
done
