
#!/bin/bash

# ReplicationController commands
kubectl create -f rc.yaml
kubectl apply -f rc.yaml
# Alternative: kubectl get replicationcontroller
kubectl get rc
kubectl get rc -o wide
kubectl get rc -o yaml
kubectl get rc -o json
kubectl describe rc rc1
kubectl delete rc rc1
kubectl delete rc --all
kubectl scale rc rc1 --replicas=5
kubectl get pods -l app=swiggy


# Here are the drawbacks of Replication controller and ReplicaSet in simple terms:
	• No rolling updates → cannot update pods smoothly without downtime 
	• No rollback support → can’t easily revert to a previous version 
	• No Auto scaling
	•  Manual updates needed → you must delete/recreate pods for changes 
	• Less user-friendly → usually not used directly (Deployment is preferred)
	• Downtime

All these drawbacks can be overcome by Deployment 

# Deployment Advantages:

• Rolling updates → update app without downtime 
• Rollback support → easily go back to previous version 
• Automatic management → manages ReplicaSets for you 
• Easy scaling → simple commands to scale up/down 
• Declarative updates → just update YAML, Kubernetes handles changes 
