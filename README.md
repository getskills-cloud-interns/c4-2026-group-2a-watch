# task-tracker infra

Terraform for the task-tracker app on AWS (eu-west-1): network, security, IAM, ECR, ECS, ALB, database and logging.

## Run
    export AWS_PROFILE=<your-profile>    # no profile is hardcoded
    aws sts get-caller-identity          # confirm the account
    cp example.tfvars terraform.tfvars   # fill in real values
    terraform init
    terraform plan -out=tfplan
    terraform apply tfplan

## State
Local for now. A shared S3 backend will be added later, so agree on one person who runs `apply`.

## Rules
- Never commit `*.tfstate`, `tfplan` or `terraform.tfvars`.
- Work on a branch and open a pull request.
- Run `terraform destroy` when done: the ALB and database cost money.
