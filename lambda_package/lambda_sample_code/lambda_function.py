import json

def lambda_handler(event, context):
    # Log the incoming event data
    print(f"Received event: {json.dumps(event)}")

    # Return a structured API Gateway response
    return {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': json.dumps({
            'message': 'Hello from Python Lambda!',
            'status': 'success'
        })
    }
