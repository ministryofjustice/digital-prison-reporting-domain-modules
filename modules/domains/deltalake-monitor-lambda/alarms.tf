locals {
  # Domain override when set, otherwise the environment default. A null result creates no alarm.
  domain_compaction_debt_thresholds = {
    for k, v in var.domain_schedules : k => coalesce(
      try(v.alert_thresholds.max_compaction_debt, null),
      var.default_alert_thresholds.max_compaction_debt
    )
    if v.enabled && (
      try(v.alert_thresholds.max_compaction_debt, null) != null ||
      var.default_alert_thresholds.max_compaction_debt != null
    )
  }

  domain_compaction_debt_dimensions = {
    for k in keys(local.domain_compaction_debt_thresholds) : k => {
      Domain  = k
      service = var.powertools_service_name
    }
  }
}

module "max_compaction_debt_alarms" {
  source = "../../common/cloudwatch-domain-alarm"

  enable                     = var.enable
  alarm_name_prefix          = var.name
  alarm_name_suffix          = "max-compaction-debt"
  alarm_description_template = "MaxCompactionDebt for domain %s exceeds threshold"

  metric_name         = "MaxCompactionDebt"
  namespace           = "DPRAgentCustomMetrics"
  statistic           = "Maximum"
  period              = 86400
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  treat_missing_data  = "notBreaching"

  thresholds    = local.domain_compaction_debt_thresholds
  dimensions    = local.domain_compaction_debt_dimensions
  sns_topic_arn = var.slack_alerts_sns_topic_arn

  tags = merge(var.tags, { alarm_type = "max-compaction-debt" })
}
