# =============== ПРОВАЙДЕР TERRAFORM ДЛЯ PROXMOX ===============
# Используется community-провайдер Telmate (официально не поддерживается HashiCorp,
# но de-facto стандарт для Proxmox). Версия 3.0.1-rc6 — стабильна на 2025 г.

terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "3.0.1-rc6"
    }
  }
}

# =============== ПОДКЛЮЧЕНИЕ К КЛАСТЕРУ PROXMOX ===============
# ⚠️ ВНИМАНИЕ: pm_tls_insecure = true — отключает проверку SSL-сертификата.
# Подходит для лабораторий. В продакшене:
#   — заменить сертификат Proxmox на доверенный, ИЛИ
#   — добавить сертификат в trust store хоста с Terraform, ИЛИ
#   — использовать pm_api_token_id + pm_api_token_secret (рекомендуется).

provider "proxmox" {
  pm_tls_insecure = true
  pm_api_url      = "https://192.168.0.208:8006/api2/json"
  pm_api_token_id = "root@pam!terraform"
  pm_api_token_secret = var.proxmox_api_token
  #pm_password     = var.proxmox_password
  #pm_user         = "root@pam"
}

