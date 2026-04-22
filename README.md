# **Fiipractic**
## Directorul extra/
Director cu chestii facute in afara cerintelor de pe GitLab final_project. Fisierele de aici din afara directorului si explicate mai jos sunt pentru cerintele de la final_project.
## VagrantFile 
Vagrantfile din lectia 1.
## Ansible
### common.yaml 
Playbook-ul pentru cerinta 11 + modificare mesaj ssh la conectare(extra).
### netdata.yaml
Playbook-ul pentru cerinta 1 de la extra; m-am asigurat ca exita pachetul python3-passlib instalat pentru modulul htpasswd pe care il folosesc ulterior care este folosit pentru a crea credentialele pentru basic authentication.
### netdata_extra_nginx.conf
Config-ul nginx folosit pentru `netdata.yaml`.

In plus fata de cerintele prpoiectului, am adaugat si conexiune securizata prin ssl.
### netdata.png netdata_basic_auth.png
Ss-urile cu functionalitatea aplicatiei netdata creata. In ss-ul `netdata.png` se poate observa conexiunea securizata.
## Dockerfile
Dockerfile-ul pentru aplicatia springboot configurat sa ruleze ca non-root si gradle build-ul este intr-un build stage diferit fata de cel in care ruleaza aplicatia.
## gitlab-ci.yml
Pipeline-ul git pentru build si deploy la aplicatie, a fost adaugata optiunea `--user root` la comanda de ansbile pentru ca gitlab-runner sa se conecteze ca root la `app`(primeam permission denied altfel).

S-au folosuit template-uri pentru login si logout la Docker care sunt folosite la cei 2 pasi de build si push a imaginii in container registry.
### deploy.yml 
Playbook-ul de Ansible pe care il executa gitlab-runner la deploy.

Am avut probleme cu biblioteca `requests` folosita de modulele de docker si a trebuit sa instalez versiunea 2.31.0 cu pip. Am incercat sa folosesc modulul Ansible package si sa pun python3-requests dar instala versiunea 2.25.1 sau ceva de genul si nu mergeau modulele de docker dupa.

Fata de scriptul din lectia 5 a mai fost adaugat parametrul port la docker_container pentru a putea fi accesat din exterior.
## gitlab_runner.png
Ss cu runner-ul proiectului de pe GitLab.
## gitlab_pipeline.png
Ss cu pipeline-ul proiectului + output-ul jobuli de build
## gitlab_certificat.png
Ss cu certificatul valid pentru GitLab si conexiunea secured.
## lectia3_nginx.conf
Config nginx de la lectia 3 cu `app.fiipractic.lan` securizat cu certificat ssl, si `netdata.fiipractic.lan` cu basic authentication + pagina de mentenanta daca serviciul netdata e oprit pe vm.
## ssh_mesaj_conectare.png
Ss cu mesajele configurate sa apara la inceputul unei conexiuni pentru cele 2 masini. 
## script_bancar.sh
Script bash cu cerintele din lectia 2.
Poate fi rulat cu:

0 \<nume> - creeaza un nou client cu numele introdus si cu soldul 0

1 \<nume> \<numar> - modifica soldul curent al clientului cu +- numarul introdus

2 \<nume> - sterge clientul cu numele introdus daca exista

3 - afiseaza lista cu toti clientii si soldul acestora

Poate fi folosit si cu nume ce contin spatii. Exista si check-uri daca sunt introduse gresit numarul/tipul argumentelor.
## sender.sh reciver.sh
Cele 2 scripturi pentru file transfer folosind nc. Argumente acceptate:

`reciver.sh`

\<nume_fisier>

\<port> <nume_fisier>

`sender.sh`


\<host> \<port> <nume_fisier>
## compose.yaml
Ridica 3 containere, unul spring normal, unul spring cu variabila de environment setata din fisierul `.env` si serverul de nginx. Doar serverul de nginx este vizibil in exterior si este un reverse proxy pentru cele 2 aplicatii spring.
## revp_lb_nginx.conf
Config nginx pentru reverse proxy si load balancer de la lectia 4.

# Probleme intampinate 
Majoritatea au fost la GitLab:
- userul gitlab-runner nu era in grupul docker si nu putea executa comenzile de docker din `gitlab-ci.yml`
- userul gitlab-runner nu putea ajunge la `app` prin ansible; prima rezolvare a fost prin adaugarea optiunii `--user root` la comanda de Ansible; am presupus ca nu e best rpactice sa faci asta asa ca mai apoi am stat si i-am facut user-ului gitlab-runner chei ssh, am facut un user ansible pe `app` unde am pus cheia publica pentru gitlab-runner; userul ansible l-am adaugat si la grupul docker pentru a putea rula comenzile docker, i-am dat si permisiuni de sudo pentru ca in playbook-ul de ansible verific daca am pip instalat si libraria requests(cum se vede in folderul `extra/`)
- modulele docker din ansible functioneaza cu o anume versiune a librariei python `requests`

Altele:
- sed-uri :)
