# NairaCart infrastructure

**Started:** December 24, 2026 · **Last updated:** December 24, 2026

The AWS infrastructure for NairaCart, a fictional Nigerian online store, built with Terraform.

This is the first of three NairaCart projects. The app pipeline and the move to Kubernetes come next. Until then, the servers run a placeholder page.

## Status

| Part | Status |
| --- | --- |
| Remote state in S3 with locking | Done |
| Network across two availability zones | Planned |
| Load balancer and Auto Scaling group | Planned |
| Private PostgreSQL database | Planned |
| Terraform checks on pull requests | Planned |
| Storefront on S3 and CloudFront | Planned |
| CloudWatch alarms | Planned |

## Target architecture

```mermaid
flowchart TB
    users([Shoppers])
    cf[CloudFront]
    s3[(Private S3 bucket<br/>storefront files)]

    subgraph vpc[VPC, two availability zones]
        subgraph public[Public subnets]
            alb[Load balancer]
            nat[NAT gateway]
        end
        subgraph app[Private app subnets]
            asg[Auto Scaling group]
        end
        subgraph data[Private database subnets]
            rds[(RDS PostgreSQL)]
        end
    end

    users --> alb
    users --> cf
    cf --> s3
    alb --> asg
    asg --> rds
    asg -->|outbound only| nat
```

## Repository layout

```
nairacart-infra/
├── environments/dev/    # The dev environment: backend, provider, module calls
├── modules/             # Reusable modules, one per part of the system
├── docs/build-log.md    # What I built each session, and what went wrong
└── README.md
```

## Set it up

You need an AWS account, Terraform 1.15 or newer, and AWS CLI 2.32 or newer, signed in with `aws login`. The Region is `eu-north-1` (Stockholm).

1. Create a bucket for the Terraform state. Bucket names are unique across AWS, so this one includes your account ID.

   ```bash
   ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
   BUCKET=nairacart-tfstate-$ACCOUNT
   aws s3api create-bucket --bucket $BUCKET --region eu-north-1 \
     --create-bucket-configuration LocationConstraint=eu-north-1
   aws s3api put-bucket-versioning --bucket $BUCKET \
     --versioning-configuration Status=Enabled
   ```

2. Put your bucket name in `environments/dev/versions.tf`.

3. Deploy:

   ```bash
   cd environments/dev
   terraform init
   terraform plan
   terraform apply
   ```

## Tear it down

```bash
cd environments/dev
terraform destroy
```

The state bucket is created outside Terraform, so `destroy` leaves it in place.

## Design decisions

| Decision | Why | Trade-off |
| --- | --- | --- |
| State in S3, not on my laptop | It is versioned and can be recovered | The bucket has to exist before the first `init` |
| S3 lock file, not a DynamoDB table | DynamoDB locking is deprecated, and this is one less resource | Needs a recent Terraform version |
| Lock file committed to git | Everyone gets the same provider versions | Upgrades have to be deliberate |

## Author

**Peter Lemule**, DevOps Engineer · [GitHub](https://github.com/lems01) · [LinkedIn](https://www.linkedin.com/in/peter-lemule-025a70136/)
