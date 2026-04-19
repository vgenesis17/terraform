## RUN BOOK
terraform -chdir=prometheus/ init
terraform -chdir=prometheus/ plan
terraform -chdir=prometheus/ apply -auto-approve


kubectl set image -n task-tracker-prod deployment/task-tracker-prod task-tracker=darkmeow/task-tracker:latest