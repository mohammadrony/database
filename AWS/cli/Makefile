# List instances for all region	
ec2-list:
	for region in `aws ec2 describe-regions --region us-east-1 --output text | cut -f4`; do \
		echo -e "\nListing instances in region:'$$region'..." \
		aws ec2 describe-instances --region $$region \
	done

# List instances id and state for all region	
ec2-list-state:
	for region in `aws ec2 describe-regions --region us-east-1 --output text | cut -f4`; do \
		echo -e "\nListing instances state in region:'$$region'..." \
		aws ec2 describe-instances --region $$region | \
		jq '.Reservations[].Instances[] | "EC2: \(.InstanceId): \(.State.Name)"' \
	done
