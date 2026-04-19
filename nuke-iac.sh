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

# environments/dev
echo "Destroying environments/dev deployment"
retry terraform -chdir=environments/dev destroy -auto-approve

# environments/prod
echo "Destroying environments/prod deployment"
retry terraform -chdir=environments/prod destroy -auto-approve && kubectl delete pv task-tracker-pv

# grafana
echo "Destroying grafana deployment"
retry terraform -chdir=grafana destroy -auto-approve

# jenkins
echo "Destroying jenkins deployment"
retry terraform -chdir=jenkins destroy -auto-approve

# prometheus
echo "Destroying prometheus deployment"
retry terraform -chdir=prometheus destroy -auto-approve

# splunk
echo "Destroying splunk deployment"
retry terraform -chdir=splunk destroy -auto-approve
