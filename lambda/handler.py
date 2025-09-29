import json

def lambda_handler(event, context):
    print("Received event:", json.dumps(event))
    for record in event.get("Records", []):
        body = record.get("body") or record.get("Body")
        print("Message body:", body)
    return {"statusCode": 200}
