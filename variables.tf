variable "db_instance_automated_backups_replications" {
  description = <<EOT
Map of db_instance_automated_backups_replications, attributes below
Required:
    - source_db_instance_arn
Optional:
    - kms_key_id
    - pre_signed_url
    - region
    - retention_period
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    source_db_instance_arn = string
    kms_key_id             = optional(string)
    pre_signed_url         = optional(string)
    region                 = optional(string)
    retention_period       = optional(number)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

