
=========================================
Topics Discussed:
### Ingress
### Context Based Routing
### Host Based Routing
### DNS Delegation
### TLS Certificate
### Automating the certifactes with TLS   (will be discussed in project)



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


# DNS Delegation urls
http://blue.dmracademy.com/
http://orange.dmracademy.com/
http://green.dmracademy.com/

# with TLS
https://blue.dmracademy.com/
https://orange.dmracademy.com/
https://green.dmracademy.com/

# commands most used:
kubectl get ingress
watch kubectl get ingress
nslookup -q=ns dmracademy.com