resource "aws_ecr_pull_through_cache_rule" "ghcr" {
  ecr_repository_prefix = "ghcr"
  upstream_registry_url = var.upstream_registry_url
  credential_arn        = var.credential_arn
}
