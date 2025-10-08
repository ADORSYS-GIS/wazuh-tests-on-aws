locals {
  name      = "tests-${var.name}"
  azs       = ["${var.region}a"]
  sg        = "${local.name}-sg"
  azs_count = length(local.azs)
}
