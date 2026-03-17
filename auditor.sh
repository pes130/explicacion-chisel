#!/usr/bin/env bash
echo "-----------------"
echo "Actualizando repositorios"
apt update
#apt full-upgrade -y

echo "-----------------"
echo "Instalando ncat"

apt install ncat net-tools mysql-client unzip nmap proxychains4 -y

echo "-----------------"
echo "Descargando Chisel"
wget -O /home/vagrant/chisel.gz https://github.com/jpillora/chisel/releases/download/v1.11.5/chisel_1.11.5_linux_amd64.gz


echo "------ FIN ------"
