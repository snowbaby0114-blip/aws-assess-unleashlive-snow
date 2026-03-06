
# AWS DevOps Assessment

## Deploy
terraform init
terraform apply -var="test_email=your_email@example.com" -var="repo_url=https://github.com/snowbaby0114-blip/aws-assessment"

## Test
cd test
python test_endpoints.py

## Destroy
terraform destroy
