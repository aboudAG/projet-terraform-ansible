# Projet Terraform + Ansible

Projet minimal qui montre la complémentarité des deux outils, entièrement en local (aucun compte cloud) :

- **Terraform** (*provisioning*) crée l'infrastructure : un conteneur Docker qui joue le rôle de serveur, et génère l'inventaire Ansible.
- **Ansible** (*configuration*) installe nginx dans ce serveur et y déploie une page web.

```
terraform apply  ──►  conteneur "web-demo" + ansible/inventory.ini
ansible-playbook ──►  nginx installé + index.html  ──►  http://localhost:8080
```

## Arborescence

```
terraform/
  main.tf         # image, conteneur, génération de l'inventaire
  variables.tf    # nom du conteneur, port
  outputs.tf      # URL du site
ansible/
  ansible.cfg
  playbook.yml    # installe nginx, copie la page, démarre nginx
  files/index.html
```

## Prérequis

Sous Windows, tout se fait dans **WSL (Ubuntu)**, car Ansible ne tourne pas nativement sous Windows.

1. Docker Desktop, avec l'intégration WSL activée (Settings → Resources → WSL integration).
2. Terraform : https://developer.hashicorp.com/terraform/install
3. Ansible :
   ```bash
   sudo apt update && sudo apt install -y pipx && pipx install --include-deps ansible
   ```

## Lancer le projet

```bash
# 1. Créer l'infrastructure
cd terraform
terraform init
terraform apply        # taper "yes"

# 2. Configurer le serveur
cd ../ansible
ansible-playbook playbook.yml

# 3. Tester
curl http://localhost:8080      # ou ouvrir l'adresse dans un navigateur
```

## Tout supprimer

```bash
cd terraform
terraform destroy      # taper "yes"
```
