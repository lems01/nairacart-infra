# Build log

One entry per build session, newest first.

<!-- Copy this block for each session.

## YYY-MM-DD: what I built

**Built:**
**Why this way:**
**What broke, and the fix:**
**How I checked it works:**
**Next:**

-->

## 2026-12-24: remote state

**Built: S3 bucket for Terraform state, with versioning and locking**

**Why this way: I want to have a state of each steps, which I can refer to if anything is broken**

**What broke, and the fix: Tried creating an IAM user for console signing in butt the new AWS experience docent allow console access for IAM user instead I used AWS login**

**How I checked it works: I used terraform init to configured the S3 backend and after using terraform plan it showed no changes**

**Next:** the network, across two availability zones.

## 2026-12-26: what I built

**Built:** a VPC across two zones with public, app and database subnets, a load balancer, and an Auto Scaling group running two private servers

**Why this way:** I wanted redundancy. The servers sit in two availability zones, so if one server or zone goes down, the other keeps the site running. The load balancer shares traffic between them and sends visitors only to servers that are healthy. The servers are in private subnets and accept traffic only from the load balancer, so they can't be attacked directly from the internet.

**What broke, and the fix:**
1. Terraform asked me for `var.app_subnet_ids`, because I ran it inside `modules/web`. I now run it only from `environments/dev`.
2. The Auto Scaling group failed on the first apply with "Access denied when attempting to assume role". AWS had only just created the role Auto Scaling needs. I waited and applied again, and it worked.

**How I checked it works:** two servers in two zones answered through the load balancer. I terminated one, and the group replaced it without any action from me.

**Next:** a private PostgreSQL database
