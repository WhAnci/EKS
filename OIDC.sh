export AWS_DEFAULT_REGION=ap-northeast-2
cluster=

issuer=$(aws eks describe-cluster \
  --name "$cluster" \
  --query 'cluster.identity.oidc.issuer' \
  --output text)

aws iam create-open-id-connect-provider \
  --url "$issuer" \
  --client-id-list sts.amazonaws.com
