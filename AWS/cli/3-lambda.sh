#!/bin/bash

# List all function
aws lambda list-functions --region us-east-1 --output text

# List functions with filtering
aws lambda list-functions --region us-east-1 --query 'Functions[].<FunctionName>' --output text

# Delete functions
functions=(`aws lambda list-functions --query 'Functions[].<FunctionName>' --output text`)
for i in "${functions[@]}"
do
   echo "Deleting $i function"
   aws lambda delete-function --function-name "$i"
done
