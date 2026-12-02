variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}

variable "region" {
  description = "Google Cloud region."
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "Google Cloud zone."
  type        = string
  default     = "us-central1-c"
}

variable "instance_name" {
  description = "Compute Engine instance name."
  type        = string
  default     = "terraform"
}

variable "machine_type" {
  description = "Compute Engine machine type."
  type        = string
  default     = "e2-micro"
}

variable "network_name" {
  description = "Existing VPC network name."
  type        = string
  default     = "default"
}

variable "network_tags" {
  description = "Network tags applied to the instance."
  type        = list(string)
  default     = ["web", "dev"]
}
