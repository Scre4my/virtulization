# =============== ПЕРЕМЕННЫЕ (без значений!) ===============
# Значения задаются в terraform.tfvars (игнорируется в Git)
# или через TF_VAR_* env-переменные.

variable "proxmox_api_token" {
  description = "API Token secret for root@pam!terraform"
  type        = string
  sensitive   = true
}

#variable "proxmox_password" {
#  description = "Пароль пользователя Proxmox (например, root@pam)"
#  type        = string
#}
