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
