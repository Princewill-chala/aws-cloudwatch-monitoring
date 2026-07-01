#!/bin/bash

# =====================================================
# AWS CloudWatch Monitoring Script
# Author: Princewill Chala
# Description:
# Creates a CloudWatch alarm to monitor EC2 CPU utilization.
# =====================================================

INSTANCE_ID="i-0123456789abcdef0"
REGION="us-east-1"
TOPIC_ARN="arn:aws:sns:us-east-1:123456789012:Default-CloudWatch-Alarms-Topic"

echo "Creating CloudWatch Alarm..."

aws cloudwatch put-metric-alarm \
  --alarm-name "DemoAlarm" \
  --alarm-description "Alarm when EC2 CPU exceeds 80%" \
  --metric-name CPUUtilization \
  --namespace AWS/EC2 \
  --statistic Average \
  --period 300 \
  --threshold 80 \
  --comparison-operator GreaterThanThreshold \
  --evaluation-periods 1 \
  --dimensions Name=InstanceId,Value=$INSTANCE_ID \
  --alarm-actions $TOPIC_ARN \
  --region $REGION

echo "CloudWatch Alarm Created Successfully."