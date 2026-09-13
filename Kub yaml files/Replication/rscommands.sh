#!/bin/bash

# ReplicaSet commands
kubectl create -f rs.yml
kubectl apply -f rs.yml
# Alternative: kubectl get replicaset
kubectl get rs
kubectl get rs -o wide
kubectl get rs -o yaml
kubectl get rs -o json
kubectl describe rs rs1
kubectl delete rs rs1
kubectl scale rs rs1 --replicas=5
kubectl get pods -l app=swiggy

kubectl label rs rs1 app=swiggy
kubectl annotate rs rs1 owner=yourname
kubectl edit rs rs1

# Notes on ReplicaSet:
# 1. ReplicaSet does not provide rolling update and rollback  history like Deployment.
# 2. ReplicaSet does self-heal by recreating pods to match desired replicas.
# 3. ReplicaSet does not manage multiple application versions; Deployment is better for that.

