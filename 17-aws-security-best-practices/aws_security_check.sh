#!/usr/bin/env bash
# Read-only AWS security checks. Changes nothing.
# Needs AWS CLI configured with a read-only profile/role.
set -uo pipefail

echo "== Root account MFA (1 = enabled) =="
aws iam get-account-summary \
  --query 'SummaryMap.AccountMFAEnabled' --output text

echo "== Security groups with SSH open to the world =="
aws ec2 describe-security-groups \
  --query "SecurityGroups[?IpPermissions[?FromPort==\`22\` && IpRanges[?CidrIp=='0.0.0.0/0']]].GroupId" \
  --output text

echo "== S3 buckets without a public-access block =="
for bucket in $(aws s3api list-buckets --query 'Buckets[].Name' --output text); do
  if ! aws s3api get-public-access-block --bucket "$bucket" >/dev/null 2>&1; then
    echo "CHECK: $bucket has no public access block"
  fi
done

echo "== Access keys older than 90 days =="
cutoff=$(date -d '90 days ago' +%s 2>/dev/null || date -v-90d +%s)
for user in $(aws iam list-users --query 'Users[].UserName' --output text); do
  aws iam list-access-keys --user-name "$user" \
    --query 'AccessKeyMetadata[].[AccessKeyId,CreateDate]' --output text |
  while read -r key created; do
    created_ts=$(date -d "$created" +%s 2>/dev/null || echo 0)
    if [ "$created_ts" -gt 0 ] && [ "$created_ts" -lt "$cutoff" ]; then
      echo "ROTATE: $user key $key created $created"
    fi
  done
done

echo "Done. Review every line above; this script made no changes."
