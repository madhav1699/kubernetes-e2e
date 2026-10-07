# Topics
1. Cluster Creation commands
2. Basic Pod Commands
3. Namespace Commands
4. Service Commands, Ingress Commands
5. Replication Controller, ReplicaSet, Deployment Commands
6. PV, PVC Volume Commands
7. ConfigMap and Secret Commands
8. Resource commands





==================================================================
Cluster Creation commands

# 1. Create GKE cluster with 2 nodes
gcloud container clusters create my-cluster \
  --zone us-central1-a \
  --num-nodes 2

# 2. Get credentials for the cluster
gcloud container clusters get-credentials my-cluster \
  --zone us-central1-a

# 3. Verify the cluster
gcloud container clusters list

# 4. Verify the Kubernetes nodes
kubectl get nodes

# 5. Check the current Kubernetes context
kubectl config current-context

# 6. Delete the cluster
gcloud container clusters delete my-cluster \
  --zone us-central1-a

# 7. Verify the cluster is deleted
gcloud container clusters list


======================================================================
# Basic Kubernetes commands:
# (create pod, get pods, delete pod, describe pod, log pod, exec into pod, label pod)
kubectl run pod1 --image=nginx
kubectl run pod1 --image=nginx --labels="app=swiggy,team=zomato"

kubectl get pods 
kubectl get pod
kubectl get po
kubectl get pods -o wide
kubectl get pods -o json
kubectl get pods -o yaml
kubectl get pods -l env=dev
kubectl get pods -l env!=dev
kubectl get pods -l "env in (test,dev)"
kubectl get pods --show-labels

kubectl delete pods --all
kubectl delete pod pod1
kubectl delete pods -l env=dev
kubectl delete pods -n usaa

kubectl describe pods
kubectl describe pod pod1
kubectl logs pod1
kubectl logs pod1 -c ctn1

kubectl exec -it pod1 -- bash
kubectl exec -it pod1 -c ctn1 --bash

kubectl label pod pod1 env=test
kubectl label pod pod1 env=prod --overwrite
kubectl label pod pod1 env-


======================================================================
# Namespace commands
kubectl create namespace dev
kubectl create ns dev
kubectl get namespaces
kubectl get ns
kubectl describe namespace dev
kubectl config set-context --current --namespace=dev
kubectl delete namespace dev

kubectl delete pod pod1 -n dev
kubectl get pods -n dev
kubectl run pod1 --image=nginx -n dev


======================================================================
# Service and Ingress commands
# Create a Deployment to expose as a Service
kubectl create deployment web --image=nginx --replicas=2
kubectl expose deployment web --name=web-service --port=80 --target-port=80 --type=ClusterIP
kubectl create -f svc.yml
kubectl get services
kubectl get svc web-service
kubectl describe service web-service
kubectl get endpoints web-service
kubectl delete service web-service
kubectl edit svc svc.yml
kubectl apply -f svc.yml


# Requires an Ingress controller in the cluster
kubectl create ingress web-ingress --rule="example.com/*=web-service:80"
kubectl get ingress
kubectl describe ingress web-ingress
kubectl delete ingress web-ingress


======================================================================
# ReplicationController, ReplicaSet, and Deployment commands
# ReplicationController is a legacy workload; use Deployments for new workloads
kubectl create replicationcontroller nginx-rc --image=nginx --replicas=3
kubectl create rc nginx-rc --image=nginx --replicas=3
kubectl create -f rc.yml
kubectl get replicationcontrollers
kubectl get rc
kubectl get rc nginx-rc
kubectl scale rc nginx-rc --replicas=5
kubectl describe rc nginx-rc
kubectl delete rc nginx-rc

# Create a ReplicaSet from a manifest file
kubectl create rs rs1 --image=nginx --replicas=3
kubectl apply -f rs.yaml
kubectl get replicasets
kubectl get rs
kubectl scale rs rs1 --replicas=4
kubectl describe rs rs1
kubectl delete -f replicaset.yaml
kubectl delete rs rs1

kubectl create deployment my-deployment --image=nginx --replicas=3
kubectl get deployments
kubectl get deploy
kubectl describe deployment my-deployment
kubectl scale deployment my-deployment --replicas=5
kubectl set image deployment/my-deployment nginx=nginx:1.27
kubectl rollout status deployment/my-deployment
kubectl rollout history deployment/my-deployment
kubectl rollout undo deployment/my-deployment
kubectl rollout undo deploy my-deployment --to-revision=2
kubectl delete deployment my-deployment


======================================================================
# PV and PVC volume commands
# Create PersistentVolume and PersistentVolumeClaim from manifest files
kubectl apply -f pv.yaml
kubectl get persistentvolumes
kubectl get pv
kubectl describe pv my-pv
kubectl apply -f pvc.yaml
kubectl get persistentvolumeclaims
kubectl get pvc
kubectl describe pvc my-pvc
kubectl delete pvc my-pvc
kubectl delete -f pv.yaml


======================================================================
# ConfigMap and Secret commands
kubectl create configmap app-config --from-literal=APP_ENV=dev --from-literal=LOG_LEVEL=info
kubectl create configmap app-settings --from-file=./app.properties
kubectl create cm cm1 --from-env-file=dev.env
kubectl create cm cm2 --from-file=folder1
kubectl get configmaps
kubectl describe configmap app-config
kubectl get configmap app-config -o yaml
kubectl delete configmap app-config

# Replace the placeholder values with actual values; do not commit real secrets
kubectl create secret generic db-secret --from-literal=username='<username>' --from-literal=password='<password>'
kubectl get secrets
kubectl describe secret db-secret
kubectl get secret db-secret -o yaml
kubectl delete secret db-secret


======================================================================
# Resource commands
kubectl set resources deployment/web --requests=cpu=100m,memory=128Mi --limits=cpu=500m,memory=256Mi
kubectl describe pod pod1
kubectl top nodes
kubectl top pods
kubectl top pods -n dev
kubectl create quota dev-quota --hard=cpu=2,memory=2Gi,pods=10 -n dev
kubectl get resourcequotas -n dev
kubectl describe resourcequota dev-quota -n dev
kubectl apply -f limitrange.yaml
kubectl get limitranges
kubectl describe limitrange -n dev
