variable "enable" {
  description = "When false, no alarms are created."
  type        = bool
  default     = true
}

variable "alarm_name_prefix" {
  description = "Prefix applied to every alarm name. The alarm key is appended with a hyphen."
  type        = string
}

variable "alarm_name_suffix" {
  description = "Optional suffix appended after the alarm key. Empty produces '<prefix>-<key>'."
  type        = string
  default     = ""
}

variable "alarm_description_template" {
  description = "Alarm description template. Use '%s' as the placeholder for the alarm key (for example the domain name)."
  type        = string
  default     = "CloudWatch alarm for %s"
}

variable "metric_name" {
  description = "The name of the CloudWatch metric to alarm on."
  type        = string
}

variable "namespace" {
  description = "The CloudWatch metric namespace."
  type        = string
}

variable "statistic" {
  description = "The statistic to apply to the metric (for example Maximum, Average, Sum)."
  type        = string
  default     = "Maximum"
}

variable "period" {
  description = "The period in seconds over which the statistic is applied."
  type        = number
  default     = 86400
}

variable "comparison_operator" {
  description = "Comparison used when comparing the statistic to the threshold."
  type        = string
  default     = "GreaterThanThreshold"
}

variable "evaluation_periods" {
  description = "The number of periods over which data is compared to the threshold."
  type        = number
  default     = 1
}

variable "treat_missing_data" {
  description = "How to treat missing data points (notBreaching, breaching, ignore, missing)."
  type        = string
  default     = "notBreaching"
}

variable "thresholds" {
  description = "Map of alarm key (for example a domain name) to numeric threshold. One alarm is created per entry."
  type        = map(number)
}

variable "dimensions" {
  description = "Map of alarm key to CloudWatch dimension name/value pairs for that alarm."
  type        = map(map(string))
  default     = {}
}

variable "sns_topic_arn" {
  description = "ARN of an SNS topic notified on ALARM and OK. Null leaves both action lists empty."
  type        = string
  default     = null
}

variable "tags" {
  description = "(Optional) Key-value map of resource tags applied to each alarm."
  type        = map(string)
  default     = {}
}
