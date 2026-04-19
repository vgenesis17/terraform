## Run book

terraform init

```bash
terraform -chdir=environments/prod init
terraform -chdir=environments/prod plan
terraform -chdir=environments/prod apply -auto-approve

```

# Scaling up and down canary

Canary @25% traffic
`terraform apply -var="replicas_canary=1" -var="replicas_stable=3"  -auto-approve`

Canary @50% traffic
`terraform apply -var="replicas_canary=2" -var="replicas_stable=2"  -auto-approve`

Canary @75% traffic
`terraform apply -var="replicas_canary=3" -var="replicas_stable=1"  -auto-approve`

Canary @100% traffic
`terraform apply -var="replicas_canary=4" -var="replicas_stable=0"  -auto-approve`

## Promotion of canary to stable

`terraform apply  -var=image_canary="darkmeow/task-tracker:latest" -auto-approve`

## Retire canary

`terraform apply -var="replicas_canary=0" -auto-approve`

# Observe canary rollout

Execute observer-canary.sh script
`watch -n 1 ./observer-canary.sh`
