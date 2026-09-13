#!/bin/bash

# ResourceQuota and LimitRange helper commands
# Usage: review and run individual lines as needed. Avoid running dangerous commands like --all in production.

# Create / apply resource quota from a file
kubectl create -f resourcequota.yml
kubectl apply -f resourcequota.yml

# Imperative creation example (create a simple quota):
# kubectl create quota my-quota --hard=cpu=2,memory=4Gi --scopes=NotTerminating --namespace=my-namespace

# Inspect quotas
kubectl get resourcequota
kubectl get resourcequota -n my-namespace
kubectl get resourcequota -o wide
kubectl get resourcequota -o yaml
kubectl get resourcequota -o json
kubectl describe resourcequota my-quota
kubectl describe resourcequota my-quota -n my-namespace

# Delete quota
kubectl delete resourcequota my-quota
kubectl delete resourcequota --all -n my-namespace

# Namespace workflows
kubectl create namespace demo-ns
kubectl apply -f resourcequota.yml -n demo-ns
kubectl get resourcequota -n demo-ns
kubectl describe resourcequota my-quota -n demo-ns

# LimitRange (controls per-pod/container defaults/limits)
kubectl create -f limitrange.yml
kubectl apply -f limitrange.yml
kubectl get limitrange
kubectl describe limitrange my-limitrange
kubectl delete limitrange my-limitrange

# Troubleshooting / usage
# Show pod resource requests/limits to see quota effects
kubectl get pods -n demo-ns -o=jsonpath='{range .items[*]}{.metadata.name} {.spec.containers[*].resources}{"\n"}{end}'

# Check quota usage summary
kubectl describe resourcequota my-quota -n demo-ns

# Example: enforce and test by creating a pod that exceeds quota (will be rejected)
# kubectl create -f pod-exceeding-quota.yml -n demo-ns

# Helpful aliases / checks
kubectl get all -n demo-ns
kubectl top pod -n demo-ns

# Notes:
# - ResourceQuota is namespace-scoped; create per-namespace.
# - Use LimitRange to set default requests/limits in a namespace so pods have resource reservations.
# - Use `kubectl describe resourcequota` to see `Used` vs `Hard` values.
