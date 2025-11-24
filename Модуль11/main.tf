# =============== РЕСУРС: ВИРТУАЛЬНАЯ МАШИНА (QEMU) ===============
# Создаёт ВМ через клонирование cloud-init шаблона.
# Используется cloud-init для настройки сети, пользователя, SSH и т.д.

resource "proxmox_vm_qemu" "gitlab" {
  # ---------- ОСНОВНЫЕ МЕТАДАННЫЕ ----------
  vmid        = 180                     # Уникальный ID ВМ в кластере (обязателен!)
  name        = "gitlab"                # Имя ВМ (отображается в веб-интерфейсе)
  target_node = "pve"                   # Имя ноды Proxmox, куда развернуть ВМ
  agent       = 1                       # Включить QEMU Guest Agent (для ciuser/cipassword)
  vm_state    = "running"               # Состояние после создания: running/stopped
  automatic_reboot = true               # Перезагрузить после cloud-init инициализации

  # ---------- РЕСУРСЫ ВМ ----------
  cores  = 2                            # Ядра CPU
  memory = 2048                         # RAM в МБ (2 ГБ)
  boot   = "order=scsi0"                # Порядок загрузки (scsi0 — основной диск)

  # ---------- КЛОНИРОВАНИЕ ИЗ ШАБЛОНА ----------
  clone      = "Ubuntu-24.04"           # Имя шаблона (должен существовать как CT/QEMU template)
  full_clone = true                     # Полное копирование (не linked clone)
  #cicustom   = "user=local:snippets/qemu-guest-agent.yml"  # доп. cloud-init конфиг

  # ---------- CLOUD-INIT ПАРАМЕТРЫ ----------
  # Эти параметры применяются **после старта ВМ**, через QEMU Guest Agent.
  ciuser     = "student"                # Имя пользователя в гостевой ОС
  cipassword = "lab123"                 # Пароль пользователя (лучше не хранить — использовать SSH-keys!)
  # sshkeys    = var.ssh_key              # Публичный ключ, добавляется в ~/.ssh/authorized_keys
  ciupgrade  = true                     # Обновить пакеты при первой загрузке (apt upgrade -y)
  ipconfig0  = "ip=192.168.0.210/24,gw=192.168.0.1"
  skip_ipv6  = true                     # Отключить IPv6 конфигурацию
  nameserver = "8.8.8.8 1.1.1.1"        # DNS-серверы

  # ---------- ДИСКИ ----------
  scsihw = "virtio-scsi-pci"            # Контроллер дисков (рекомендуется для Ubuntu)
  
  disks {
    scsi {
      scsi0 {
        disk {
          storage = "local-lvm"         # Хранилище (должно существовать в Proxmox)
          size    = "24G"               # Размер диска
          iothread = true               # Улучшает производительность I/O
        }
      }
    }
    ide {
      ide2 {
        cloudinit {
          storage = "local-lvm"         # Хранилище для cloud-init конфигурации (обычно то же)
        }
      }
    }
  }

  # ---------- СЕТЬ ----------
  network {
    id     = 0                          # ID сетевого адаптера
    model  = "virtio"                   # Драйвер (virtio — быстрее)
    bridge = "vmbr0"                    # Мост (стандартный в Proxmox)
  }
}