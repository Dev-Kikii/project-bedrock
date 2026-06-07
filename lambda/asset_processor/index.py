import json
import urllib.parse


def lambda_handler(event, context):
    """
    Process S3 object creation events.
    Logs the name of uploaded files to CloudWatch.
    """
    # Extract bucket and key from S3 event
    bucket = event['Records'][0]['s3']['bucket']['name']
    key = urllib.parse.unquote_plus(
        event['Records'][0]['s3']['object']['key'],
        encoding='utf-8'
    )

    # Log the received file
    print(f"Image received: {key}")

    return {
        'statusCode': 200,
        'body': json.dumps({
            'message': f'Processed file: {key}',
            'bucket': bucket
        })
    }
