## Basic terraform commands

```sh
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply -auto-aprove
terraform destroy -auto-aprove
terraform state list

```
## Setup cluster


### Create s3 bucket with versioning enabled ntserashchuk-terraform-state
```
# Create the bucket
aws s3api create-bucket \
  --bucket ntserashchuk-terraform-state \
  --region eu-west-1 \
  --create-bucket-configuration LocationConstraint=eu-west-1 \
  --profile default

# Enable versioning
aws s3api put-bucket-versioning \
  --bucket ntserashchuk-terraform-state \
  --versioning-configuration Status=Enabled \
  --region eu-west-1 \
  --profile default

# Verify versioning
aws s3api get-bucket-versioning \
  --bucket ntserashchuk-terraform-state \
  --region eu-west-1 \
  --profile default
```

### Add new context to /Users/user/.kube/config 
```
aws eks --region eu-west-1 update-kubeconfig --name eks-cluster
```

## Other
```
aws ec2 describe-instance-type-offerings --location-type availability-zone --filters Name=instance-type,Values=t3.micro --region eu-west-1 --output table
```


Connect to bastion ec2 instance
```
ssh -i ./private-key/ntserashchuk-key.pem ec2-user@52.49.159.144
```

From bastion instance connect to worker node in private network
```
ssh -i /home/ec2-user/.ssh/ntserashchuk-key.pem ec2-user@10.0.101.120
```

Kubelet and kubeproxy runs on worker node
```
ps -ef | grep kube
```

Kubelet config
```
cat /etc/kubernetes/kubelet/config.json
cat /var/lib/kubelet/kubeconfig
```

```
wget https://21E41C7806E7AB8CEA7EED80055302D2.gr7.eu-west-1.eks.amazonaws.com
```


Troubleshooting pod troubleshooting image
```
kubectl run temp-pod --image nicolaka/netshoot --restart=Never
kubectl get po -o wide
```

Expose pod as a service
```
kubectl expose pod temp-pod --type=NodePort --port=80 --name=temp-service
kubectl logs temp-pod

kubectl exec -it temp-pod -- /bin/bash
```

Expose replica set as a service
```
kubectl expose rs hello-rs --type=NodePort --port=80 --target-port=80 --name=hello-s
```

Create deployment
```
kubectl create deployment hello-d --image nginxdemos/hello
kubectl rollout history deployment hello-d
kubectl rollout undo deployment hello-d
```



Verify OpenID Connect endpoint is accessible
```
https://oidc.eks.eu-west-1.amazonaws.com/id/1D517C51026793375DAF44B635B08FCE/.well-known/openid-configuration
```

Attach to MySql 
```
kubectl run -it --rm --image=mysql --re
start=Never mysql-client -- mysql -h mysql -pdbpassword11
```


### Create AWS IAM User with AdminAccess
```
aws iam create-user --user-name natallia-eksadmin
aws iam attach-user-policy --user-name natallia-eksadmin --policy-arn arn:aws:iam::aws:policy/AdministratorAccess
aws iam create-login-profile --user-name natallia-eksadmin --password @natallia-NNN-password$123! --no-password-reset-required
aws iam create-access-key --user-name natallia-eksadmin
```


### Configure AWS profile for created user
```
aws configure list
aws configure list-profiles
aws configure --profile natallia-eksadmin
```

### Confugure kubeconfig
```
cat /Users/user/.kube/config 
cat $HOME/.kube/config
aws eks --region eu-west-1 update-kubeconfig --name eks-cluster --profile natallia-eksadmin
aws eks --region eu-west-1 update-kubeconfig --name eks-cluster --profile default
aws iam get-user --user-name natallia-eksadmin
```


```
export AWS_PROFILE=natallia-eksadmin
aws sts get-caller-identity
```

### Create AWS IAM User with Basic Access
```
aws iam create-user --user-name natallia-eksbasic
aws iam create-login-profile --user-name natallia-eksbasic --password @natallia-NNN-password$123! --no-password-reset-required
aws iam create-access-key --user-name natallia-eksbasic
aws iam get-user --user-name natallia-eksbasic

aws configure --profile natallia-eksbasic
export AWS_PROFILE=natallia-eksbasic

aws iam create-policy --policy-name eks-full-access-policy --policy-document file://eks-full-access-policy.json
aws iam attach-user-policy --policy-arn arn:aws:iam::457621336577:policy/eks-full-access-policy --user-name  natallia-eksbasic

aws eks --region eu-west-1 update-kubeconfig --name eks-cluster --profile natallia-eksbasic
```

```
POLICY=$(echo -n '{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Principal":{"AWS":"arn:aws:iam::457621336577:root"},"Action":"sts:AssumeRole","Condition":{}}]}')


aws iam create-role \
  --role-name eks-admin-role \
  --description "K8s Admin Role (for AWS IAM Authenticator for K8s)" \
  --assume-role-policy-document "$POLICY" \
  --output text \
  --query 'Role.Arn' 

aws iam create-group --group-name eksadmins


ADMIN_GROUP_POLICY=$(echo -n '{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowAssumeOrganizationAccountRole",
      "Effect": "Allow",
      "Action": "sts:AssumeRole",
      "Resource": "arn:aws:iam::457621336577:role/eks-admin-role"
    }
  ]
}')

aws iam put-group-policy \
--group-name eksadmins \
--policy-name eksadmins-group-policy \
--policy-document "$ADMIN_GROUP_POLICY"


aws iam create-user --user-name natallia-eksadmin
aws iam add-user-to-group --group-name eksadmins --user-name natallia-eksadmin
aws iam create-login-profile --user-name natallia-eksadmin --password @natallia-NNN-password$123! --no-password-reset-required
aws iam create-access-key --user-name natallia-eksadmin
```

