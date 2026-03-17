Vagrant.configure("2") do |config|

# Definición del equipo auditor
  config.vm.define "auditor" do |auditor|
    auditor.vm.box = "bento/ubuntu-24.04"
    auditor.vm.hostname = "auditor"
    auditor.vm.network "private_network", ip: "192.168.56.230", netmask: "255.255.255.0"
    auditor.vm.provision "shell", path: "auditor.sh"
    auditor.vm.provision "shell",
        run: "always",
        inline:  "ip route del default"       
    auditor.vm.provider "virtualbox" do |vb|
        vb.name = "auditor"
        vb.gui = true
        vb.memory = "1024"
        vb.cpus = 1
        vb.linked_clone = true
        vb.customize ["modifyvm", :id, "--groups", "/Pivoting"]
    end
  end        
  
  
# Definición de máquina pivot
  config.vm.define "pivot" do |pivot|
    pivot.vm.box = "bento/ubuntu-24.04"
    pivot.vm.hostname = "pivot"
    pivot.vm.network "private_network", ip: "192.168.56.240", netmask: "255.255.255.0"
    pivot.vm.network "private_network", ip: "192.168.57.240", netmask: "255.255.255.0"
    pivot.vm.provision "shell", path: "pivot.sh"
    pivot.vm.provision "shell",
        run: "always",
        inline:  "ip route del default"       
    pivot.vm.provider "virtualbox" do |vb|
        vb.name = "pivot"
        vb.gui = true
        vb.memory = "1024"
        vb.cpus = 1
        vb.linked_clone = true
        vb.customize ["modifyvm", :id, "--groups", "/Pivoting"]
    end
  end

# Definición del servidor interno
  config.vm.define "server" do |server|
    server.vm.box = "bento/ubuntu-24.04"
    server.vm.hostname = "server"
    server.vm.network "private_network", ip: "192.168.57.230", netmask: "255.255.255.0"
    server.vm.provision "shell", path: "server.sh"
    server.vm.provision "shell",
        run: "always",
        inline:  "ip route del default"   
    server.vm.provider "virtualbox" do |vb|
        vb.name = "server"
        vb.gui = true
        vb.memory = "1024"
        vb.cpus = 1
        vb.linked_clone = true
        vb.customize ["modifyvm", :id, "--groups", "/Pivoting"]
    end
  end
end
