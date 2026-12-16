# terraform-acuris-fastly-routing-config-s3-with-user

Creates an IAM user with read-only access to a private S3 bucket (`s3:ListBucket`, `s3:GetBucketLocation`,
`s3:*GetObject*`), an access key for it, and stores the key id and secret in AWS Secrets Manager
(`<user_name>-access-key-id`, `<user_name>-secret-access-key`).

## 2.0.0: Fastly decoupled

Earlier versions also read the secrets back and used them to generate Fastly VCL (`vcl_recv`, `vcl_backend`, via
`fastly-routing-config-s3`). Fastly is no longer used, so **2.0.0 generates no VCL and calls no Fastly module**.

Breaking changes
- Outputs `vcl_recv` and `vcl_backend` are removed. Remove them from `custom_vcl_recv` / `custom_vcl_backends` in your
  router module call (or delete the call to this module if nothing else needs the S3 user).
- Inputs `vcl_recv_condition` and `backend_name` are deprecated and ignored (now optional) so you can bump the version
  first and tidy the arguments afterwards.
- Requires Terraform >= 0.13 and declares the `aws` provider source.
- New outputs: `user_name`, `user_arn`, `access_key_id_secret_arn`, `secret_access_key_secret_arn`.

Not changed: all managed resources keep their addresses and arguments (`aws_iam_user.user`, `aws_iam_access_key.key`,
`aws_iam_user_policy.user_policy`, the two `aws_secretsmanager_secret` / `_secret_version` pairs), so upgrading from 1.x
plans **no changes** to the IAM user, key or secrets. The two `data "aws_secretsmanager_secret_version"` read-backs are
gone because only the VCL used them.

Whether the user and key are still needed at all (nothing in Fastly uses them now) is a separate decision: once no
consumer reads the secrets, delete the module call and Terraform will destroy the user, key and secrets.

## Inputs
| name | description |
|---|---|
| `user_name` | name of the IAM user (also the prefix of the secret names) |
| `s3_bucket_name` | bucket the user may read |
| `vcl_recv_condition`, `backend_name` | deprecated, ignored |
