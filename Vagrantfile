Vagrant.configure("2") do |config|                      #Specify the version of the object “config”;​

    os = "generic/rocky9"
    host_net = "192.168.100"
    config.vm.synced_folder '.', '/vagrant', disabled: true
	
	#Configurare FiiPractic-App
	
	config.vm.define :app do |app_config|               #Define the VM object;​
        app_config.vm.provider "virtualbox" do |vb|     #Specify which provider should be used;​
            vb.memory = "2048"
            vb.cpus = 2                                 #Specify the properties of the VM;​
            vb.name = "FiiPractic-App-Proiect"
        end
        app_config.vm.host_name = 'app.fiipractic.lan'
        app_config.vm.box = "#{os}"
        app_config.vm.network "private_network", ip: "#{host_net}.10"
        app_config.vm.provision "shell", inline: <<-SHELL             #Optionally, we can add a provisioning step.​
            echo "root:fiipractic" | chpasswd
            echo "PasswordAuthentication yes" > /etc/ssh/sshd_config.d/99-vagrant.conf
            echo "PermitRootLogin yes" >> /etc/ssh/sshd_config.d/99-vagrant.conf
            systemctl restart sshd
            yum install -y git
            yum install -y vim
            echo "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJtds19TFwk2XhExrWHpkIFD/6wB/BQytHmb0wN8mp1G Vlad@DESKTOP-C49S4JO" > ~/.ssh/authorized_keys
        SHELL
    end
	
	#Configurare FiiPractic-GitLab
	
	config.vm.define :gitlab do |gitlab_config|
        gitlab_config.vm.provider "virtualbox" do |vb|     #Specify which provider should be used;​
            vb.memory = "4096"
            vb.cpus = 4                                 #Specify the properties of the VM;​
            vb.name = "FiiPractic-GitLab-Proiect"
        end
        gitlab_config.vm.host_name = 'gitlab.fiipractic.lan'
        gitlab_config.vm.box = "#{os}"
        gitlab_config.vm.network "private_network", ip: "#{host_net}.20"
        gitlab_config.vm.disk :disk, size: "30GB", primary: true
        gitlab_config.vm.provision "shell", inline: <<-SHELL             #Optionally, we can add a provisioning step.​
            echo "root:fiipractic" | chpasswd
            echo "PasswordAuthentication yes" > /etc/ssh/sshd_config.d/99-vagrant.conf
            echo "PermitRootLogin yes" >> /etc/ssh/sshd_config.d/99-vagrant.conf
            systemctl restart sshd
            yum install -y git
            yum install -y vim
            echo "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJtds19TFwk2XhExrWHpkIFD/6wB/BQytHmb0wN8mp1G Vlad@DESKTOP-C49S4JO" > ~/.ssh/authorized_keys
        SHELL
	end
end


