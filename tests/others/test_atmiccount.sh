aws dynamodb \
    --profile localstack \
    put-item \
    --table-name Users \
    --item '{"UserId": {"S": "u_counter"}, "Email": {"S":"counter@example.com"}, "Count": {"N": "0"}}'


# アトミックインクリメント
aws dynamodb \
    --profile localstack \
    update-item \
    --table-name Users \
    --key '{"UserId": {"S": "u_counter"}, "Email": {"S":"counter@example.com"}}' \
    --update-expression "ADD #C :inc" \
    --expression-attribute-names '{"#C":"Count"}' \
    --expression-attribute-values '{":inc":{"N":"1"}}' \
    --return-values ALL_NEW

# output
#{
#    "Attributes": {
#        "UserId": {
#            "S": "u_counter"
#        },
#        "Email": {
#            "S": "counter@example.com"
#        },
#        "Count": {
#            "N": "1"
#        }
#    }
#}

# アトミックデクリメント
aws dynamodb \
    --profile localstack \
    update-item \
    --table-name Users \
    --key '{"UserId": {"S": "u_counter"}, "Email": {"S":"counter@example.com"}}' \
    --update-expression "ADD #C :dec" \
    --expression-attribute-names '{"#C":"Count"}' \
    --expression-attribute-values '{":dec":{"N":"-1"}}' \
    --return-values ALL_NEW

# output
#{
#    "Attributes": {
#        "UserId": {
#            "S": "u_counter"
#        },
#        "Email": {
#            "S": "counter@example.com"
#        },
#        "Count": {
#            "N": "0"
#        }
#    }
#}

