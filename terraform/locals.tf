locals {
  common_tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      CreatedAt   = timestamp()
    },
    var.tags
  )

  name_prefix = "${var.project_name}-${var.environment}"

  services = {
    catalog       = var.catalog_image_uri
    users         = var.users_image_uri
    payments      = var.payments_image_uri
    notifications = var.notifications_image_uri
  }
}
