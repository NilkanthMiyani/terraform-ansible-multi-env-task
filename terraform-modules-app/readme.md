# Terraform + Ansible Multi-Environment Workflow

This project demonstrates a simple and practical DevOps workflow using **Terraform** and **Ansible** to manage multiple environments (**dev**, **stg**, **prd**).

The goal of this project is to show how infrastructure is created using Terraform and then configured using Ansible in a clean and automated way.

---

## 🔁 Simple Workflow

### Step 1: Create Infrastructure using Terraform
- Terraform is used to provision EC2 instances on AWS.
- Separate environments are created:
  - dev
  - stg
  - prd
- Terraform also manages the SSH key pair used to access the servers.
- After creation, Terraform outputs the public IP addresses of the EC2 instances.

**Terraform Commands Used:**
```bash
terraform init
terraform apply -auto-approve
terraform output
```

**Execute Shell Script:**
```bash
./update_inventories.sh
```

**Ansible Commands Used:**
```bash
ansible -i inventories/dev all -m ping
ansible-playbook -i inventories/dev playbooks/install-nginx.yml
ansible-playbook -i inventories/stg playbooks/install-nginx.yml
ansible-playbook -i inventories/prd playbooks/install-nginx.yml
```
