# Proxmox + Terraform Lab

## Описание
Инфраструктура как код для развертывания ВМ в Proxmox с помощью Terraform.

## Требования
- Proxmox 8.4+
- Terraform 1.4+
- Cloud-init шаблон `Ubuntu-24.04` (ID 9000)

## Установка
1. Склонируйте репозиторий  
2. Создайте `terraform.tfvars` на основе `terraform.tfvars.example`  
3. Запустите:
   ```bash
   terraform init
   terraform apply

## Создание cloud-init шаблон (Ubuntu 24.04)
1. Загрузите официальный cloud-init образ:
wget https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img
2. Создайте шаблон через CLI (на ноде Proxmox):
qm create 9000 --name "Ubuntu-24.04" --memory 2048 --cores 2 --net0 virtio,bridge=vmbr0
qm importdisk 9000 noble-server-cloudimg-amd64.img local-lvm
qm set 9000 --scsihw virtio-scsi-pci --scsi0 local-lvm:vm-9000-disk-0
qm set 9000 --ide2 local-lvm:cloudinit
qm set 9000 --boot c --bootdisk scsi0
qm set 9000 --serial0 socket --vga serial0
qm set 9000 --agent enabled=1
qm template 9000