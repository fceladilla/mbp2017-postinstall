#!/bin/bash
set -e

echo "======================================"
echo " Post-install MacBook Pro 2017 Ubuntu"
echo "======================================"
echo ""
echo "IMPORTANTE: Conecta el adaptador Ethernet antes de continuar."
echo "Presiona Enter para comenzar o Ctrl+C para cancelar."
read

echo "[1/4] Actualizando sistema..."
sudo apt update && sudo apt upgrade -y

echo "[2/4] Instalando drivers WiFi Broadcom..."
sudo apt install -y bcmwl-kernel-source

echo "[3/4] Instalando control de ventiladores..."
sudo apt install -y mbpfan
sudo systemctl enable mbpfan --now

echo "[4/4] Instalando herramientas de energía..."
sudo apt install -y tlp tlp-rdw powertop
sudo systemctl enable tlp --now

echo ""
echo "======================================"
echo " Todo listo!"
echo " Reinicia el equipo para activar WiFi."
echo "======================================"
