



## Run book

terraform init


 
```bash
cd environments/dev
terraform plan  
terraform apply   -auto-approve 
``

if running in relative path :
```bash

terraform -chdir=environments/dev init
terraform -chdir=environments/dev plan
terraform -chdir=environments/dev -auto-approve  apply

```

# change enviroment variable 



# Scaling up and down canary



canary @25% traffic

terraform plan  -var="replicas_canary=1
terraform plan  -var="replicas_stable=3

terraform apply -var="replicas_canary=1 -auto-approve
terraform apply  -var="replicas_stable=3 -auto-approve






## Promote canary to dev 


terraform apply  -target=kubernetes_deployment.task_tracker_deployment_stable -var="image=dark-meow/task-tracker:latest -auto-approve


