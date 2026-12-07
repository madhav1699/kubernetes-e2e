# Session 1
    Kubernetes ADM Cluster Creation
    Kubernetes managed cluster creation

### Kubernetes managed cluster creation

# 1. Create GKE cluster with 2 nodes
gcloud container clusters create my-cluster \
  --zone us-central1-a \
  --num-nodes 2


# 2. Get credentials for the cluster
gcloud container clusters get-credentials my-cluster  --zone us-central1-a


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