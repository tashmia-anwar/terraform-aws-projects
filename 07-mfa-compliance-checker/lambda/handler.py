import os
import boto3

iam = boto3.client('iam')
sns = boto3.client('sns')

SNS_TOPIC_ARN = os.environ['SNS_TOPIC_ARN']

'''
Logic:
1. List all IAM users
2. Loop through all users
    3. For each user, check if they have a MFA device
        4. If a user has no MFA devices attached, append to a list
6. If the list has anything in it, notify through SNS
'''

# Lists users with access keys older than 90 days
def get_mfa_details():
    users = iam.list_users()

    missing_mfa_device = []

    for user in users['Users']:
        username = user['UserName']
        mfa_device = iam.list_mfa_devices(UserName=username)
        
        if not mfa_device['MFADevices']:
                missing_mfa_device.append({
                    'username': username
                })
    return missing_mfa_device

# SNS alert for old access keys
def send_alert(missing_mfa_device):
    message = ""

    for user in missing_mfa_device:
        message += f"User: {user['username']} has no MFA device attached. Please attach a device for MFA compliance."
        
    sns.publish(
        TopicArn = SNS_TOPIC_ARN,
        Subject = "MFA Device Required",
        Message = message
    )

def lambda_handler(event,context):
    mfa_compliance_check = get_mfa_details()

    if mfa_compliance_check:
        send_alert(mfa_compliance_check)