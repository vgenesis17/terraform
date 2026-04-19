
# Infrastructure-as-a-Code: Automating Infrastructure and Application Deployment using Terraform 

## Project Solution Definition:

## Executive Summary

The project establishes a robust, fully automated solution for infrastructure and application deployment utilizing an Infrastructure-as-Code (IaC) paradigm. The solution employs ***Terraform*** as the primary IaC tool, enabling declarative management of all kubernetes core objects and application resources, and implements a progressive delivery strategy, including Canary Deployment, across segregated development and production environments. The architecture integrates ***Jenkins*** for Continuous Integration/Continuous Deployment (CI/CD) and leverages the Kubernetes as the provider provider for defining core application objects.  
**see** full documetation : https://horn-jump-d68.notion.site/The-A-Team-IaC-Case-Study-275c2124caa480699971e94c701f3572

## Architecture Overview: 
![alt text](application/image.png)
## ● Provision Jenkins via Terraform 

```php
├── application/
├── environments/
├── grafana/
├── jenkins/
│   ├── Jenkinsfile                   (Defines the pipeline to run when PR is merge )
│   ├── main.tf                       (Kubernetes as the provider together with helm charts installation of jenkins)
│   ├── README.md
│   ├── service_monitor_crd.yaml      (In case CRD ServiceMonitor is not when running `terraform apply`, apply this )
│   ├── values.yaml                   (Configuration as a Code (jCasC))
│   └── variables.tf                  (Variables definition)
|   └── validate/Jenkinsfile          (During Pull request, this pipeline defines the validation of any infrastructure changes )

```


The Jenkins CI/CD server itself is provisioned via Terraform, utilizing ***Jenkins Configuration as a Code (JCasC)*** to automate its setup and configuration (values.yaml).

To to set up the jenkins server, run the following commands : 

```bash
terraform -chdir=jenkins/ init
terraform -chdir=jenkins/ plan
terraform -chdir=jenkins/ apply -auto-approve
```
Pipeline Definition: 

## Jenkins as IAC 

The jenkins/ directory houses the Jenkinsfile (defining the pipeline stages), along with Terraform configuration (main.tf, variables.tf) for Jenkins-related resources, and Kubernetes manifest files (service_monitor_crd.yaml) necessary for monitoring integration ( if needed and not yet installed ). 


## ● Infrastructure Changes (Terraform-first workflow)

The team define all our kubernetes core objects in terraform files (*.tf) and followed the terraform first workflow. 

Full environment folder structure: 
```php
├── environments/
│   ├── dev/
│   │   ├── .terraform.lock.hcl
│   │   ├── deployment-stable-dev.tf  (Terraform deployment for 'stable' on dev)
│   │   ├── main.tf                   (Kubernetes as the provider)
│   │   ├── namespace.tf              (Namespace of the deployment)
│   │   ├── output.tf                 (Shows the variables changes)   
│   │   ├── README.md                 
│   │   ├── storage.tf                (Terraform storage pv and pvc definitions)
│   │   ├── svc.tf                    (Terraform service definition)
│   │   └── variables.tf
│   └── prod/
│       ├── cleanup.sh                  (Shell script for cleanup)
│       ├── deployment-canary.tf        (Terraform deployment for 'canary' on prod)
│       ├── deployment-stable-prod.tf   (Terraform deployment for 'stable' on prod)
        ├── main.tf
        ├── namespace.tf
        ├── output.tf
        ├── README.md
        ├── storage.tf
        ├── svc.tf                      (Terraform service definition)
        └── variables.tf
```
The team has a total of 3 deployments, first dev to verify and test the application and second is the canary deployment and lastly the production deployment.

To deploy dev:
```bash
terraform -chdir=environments/dev init
terraform -chdir=environments/dev plan
terraform -chdir=environments/dev apply -auto-approve
```

To deploy canary + prod :

```bash
terraform -chdir=environments/prod init
terraform -chdir=environments/prod plan
terraform -chdir=environments/prod apply -auto-approve
```

Deployment Definitions:
| Stage | Environment | Deployment Strategy |
| :--- | :--- | :--- |
| **Development/Testing** | `environments/dev` | **Stable Deployment** (`deployment-stable-dev.tf`) - This is the initial stage where new application features are verified and thoroughly tested before promotion to production readiness. |
| **Production Release** | `environments/prod` | **Canary Deployment** (`deployment-canary.tf`) - A new The new version is released to a small subset of production users/servers. This stage is critical for checking for application bugs or performance regressions in a live setting before a full rollout. |
| **Production Rollout** | `environments/prod` | **Stable Deployment** (`deployment-stable-prod.tf`) - Upon successful validation of the Canary deployment, the new version completely replaces the old stable version across the entire production environment. |

```bash
terraform -chdir=environments/prod init
terraform -chdir=environments/prod plan
terraform -chdir=environments/prod apply -auto-approve

```

### Scaling up and down canary

Canary @25% traffic:  
`terraform apply -var="replicas_canary=1" -var="replicas_stable=3"  -auto-approve`

Canary @50% traffic:  
`terraform apply -var="replicas_canary=2" -var="replicas_stable=2"  -auto-approve`

Canary @75% traffic:  
`terraform apply -var="replicas_canary=3" -var="replicas_stable=1"  -auto-approve`

Canary @100% traffic:  
`terraform apply -var="replicas_canary=4" -var="replicas_stable=0"  -auto-approve`

### Promotion of canary to stable

`terraform apply  -var=image_canary="darkmeow/task-tracker:latest" -auto-approve`

### Retire canary

`terraform apply -var="replicas_canary=0" -auto-approve`

### Observe canary rollout

Execute observer-canary.sh script
`watch -n 1 ./observer-canary.sh`







