# Try and try
retry() {
  retries=0
  while ! $@
  do
    echo "Retrying..."
    sleep 1
    retries+=1
    if [[ $retries -gt 10 ]]
    then
      echo "Maximum retries reached"
      exit 10
    fi
  done
}

# environment/dev - port: 30082
echo "Initializing environments/dev"
terraform -chdir=environments/dev init && retry terraform -chdir=environments/dev apply -auto-approve -var-file=terraform.tfvars

# environment/prod - port: 30081
echo "Initializing environments/prod"
terraform -chdir=environments/prod init && retry terraform -chdir=environments/prod apply -auto-approve -var-file=terraform.tfvars

# grafana - port: 32000 | creds: admin admin
echo "Initializing grafana"
terraform -chdir=grafana init && retry terraform -chdir=grafana apply -auto-approve -var-file=terraform.tfvars

# jenkins - port: 30777 | creds: admin Adm!n321
echo "Initializing jenkins"
terraform -chdir=jenkins init && retry terraform -chdir=jenkins apply -auto-approve -var-file=terraform.tfvars

# prometheus - port: 30895 | creds: admin test
echo "Initializing prometheus"
terraform -chdir=prometheus init && retry terraform -chdir=prometheus apply -auto-approve -var-file=terraform.tfvars

# splunk  - port: 30080 | creds: admin Adm!n123
echo "Initializing splunk"
terraform -chdir=splunk init && retry terraform -chdir=splunk apply -auto-approve -var-file=terraform.tfvars
echo "Loading splunk"
# Wait 4 mins for splunk to be fully functional
sleep 240