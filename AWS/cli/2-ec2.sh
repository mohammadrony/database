#!/bin/bash

# List running instances
for REGION in ap-southeast-1; do
  echo -e "\nInstances in '$REGION'..";
  aws ec2 describe-instances --region $REGION | jq '.Reservations[].Instances[] | "EC2: \(.InstanceId): \(.State.Name)"'
done

aws ec2 describe-instances --query 'Reservations[].Instances[*].{InstanceType: InstanceType, InstanceId: InstanceId, State: State.Name}' --profile lab --output table

aws ec2 describe-instances --filters Name=instance-state-name,Values=running  --query 'Reservations[].Instances[*].{InstanceType: InstanceType, InstanceId: InstanceId, State: State.Name}' --profile lab --output table
