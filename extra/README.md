# **Extra**
## Vagrantfile
Un vagrantfile care foloseste un vector de vmuri pentru a nu repeta cod.

Pentru fiecare vm am un script bash care ruleaza la provision si instaleaza pachete necesare, creeaza chei ssh, creeaza root ca si un certificat cu acesta pe `gitlab`, creeaza un user `ansible` pe `app` care va fi solosit de catre user-ul `gitlab-runner` de pe `gitlab` cand va executa comenzi din playbookul `deploy.yml`(mai trebuie adaugat si la grupul de `docker` pentru a putea executa comenzile de docker dar asta se va face mai tarziu dupa ce se instaleaza docker cu playbook-ul `netdata.yaml`).
## Directorul scripturi/
Contine scripturile specifice fiecarui vm care se executa la provision mentionat mai sus.

#### !!! Inainte de a crea cele 2 vm-uri cu Vagrant, trebuie adaugata cheia publica SSH a host os-ului in ambele scripturi.
##
Dupa ce se fac cele 2 vm-uri cu `vagrant up --provision` trebuie instalat root ca-ul pe host, si copiate cheile publice ssh de pe un vm pe altul.

#### !!! Dupa se initializa conexiunile ssh. Se da ssh de la root@gitlab la root@gitlab si root@app si se apasa yes.

Dupa asta se poate rula `ansible-playbook -i inventory.ini common.yaml netdata.yaml` (sunt cele din cerintele la proiect, instaleaza docker, gitlab pe `gitlab`, certificatele, nginx pe `app`, etc.)(in aceste playbook-uri am adaugat si verificari ca anumite librarii pe care le folosesc modulele sunt prezente pentru a fi sigur ca ruleaza mereu).

Se adauga pe host os in `hosts`:

```
192.168.100.10 app.fiipractic.lan netdata.fiipractic.lan 
192.168.100.20 gitlab.fiipractic.lan
```

Ar trebui sa putem de pe host os sa intram pe `netdata.fiipractic.lan`.

Ne logam cu user:`user` si parola:`parola` si putem vedea serviciul netdata si conexiune securizata prin ssl.

Mai departe, putem rula scriptul bash `script_init_gitlab.sh` care face configurarile de baza.

Se continua cu pasii din lectia 5 despre GitLab pana la initial commit cand o sa adaugam `springboot/`(de la lectia 4), dar cu Dockerfile-ul din repo-ul si folder-ul asta(sau anterior).

Mai departe in GitLab se fac runnerul, tokenul si variabilele CI/CD.

Inainte de a da push la `.gitlab-ci.yml` si `deploy.yml`, mai trebuie facute niste setari pentru user-ul `gitlab-runner` creat pe vm-ul `gitlab`(pe langa cele din lectia 5 care copiaza cheria privata in home).

Pe `gitlab`:
```
usermod -aG docker gitlab-runner
su - gitlab-runner
#am nevoie de o cheie ssh pt user-ul gitlab-runner pe care sa o pun in authorized_keys la user-ul ansible de pe vm-ul app
ssh-keygen -t rsa -f ~/.ssh/cheie_gr -P ""
cat ~/.ssh/cheie_gr.pub
#se copiaza aceasta cheie in .ssh/authorized_keys a userului ansible de pe masina app
echo "app.fiipractic.lan ansible_user=ansible ansible_ssh_private_key_file=~/.ssh/cheie_gr" > ~/inventory.ini

!!!
Inainte de a iesi se da un ansible all -i inventory.ini -m ping --- apoi se apasa yes pentru a initializa conexiunea dintre cei 2 useri
!!!

exit
```

Apoi revenim si la ce am zis mai sus, trebuie sa adaugam user-ul `ansible` din `app` in grupul docker pentru a putea executa comenzile de docker fara drepturi sudo. Pe `app` `usermod -aG docker ansible`(am facut asta si pentru user-ul `gitlab-runner` de pe `gitlab` in scriptul `script_useri_gitlab.sh`).

Se pot pushui `.gitlab-ci.yml` si `deploy.yml` in proiectul de pe GitLab.

Ar trebui sa fie executate toate job-urile din pipeline cu succes (sper :) )(la mine a functionat tot workflow-ul :) ) si dupa pe host os se poate intra pe `app.fiipractic.lan:8080` si se vede aplicatia springboot(i-am pus si variabila env in `deploy.yml`).
# Alte chestii extra
Dupa prima saptamana m-am jucat cu Vagrant si am incercat sa imi fac un Vagrantfile care sa imi ridice 2 masini virtuale de care aveam nevoie pentru o materie la facultate; pentru asta mi-am facut un `.box` de la vm-ul deja existent, mi-am facut cont la HashiCorp si am incarcat-o in repo-ul public Vagrant :). Dupa o multime de setari si incercari esuate de a face toate setarile din documentatie pt user vagrant si ssh, am reusit sa o fac sa mearga dar doar daca fortezi din Vagrantfile ca Vagrant sa se conecteze la vm-uri prin SSH cu parola (am pus cheile publice Vagrant pe vm dar nu vrea SSH normal(m-am jucat si cu permisiuni la fisierul .ssh/authorized_keys si tot nu a mers)).