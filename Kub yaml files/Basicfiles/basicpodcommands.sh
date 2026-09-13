
#kops cluster creation
kops create cluster --name madhav.k8s.local --zones us-east-1a --master-size t2.medium --node-size t2.micro
kops update cluster --name madhav.k8s.local --yes --admin
kops get cluster
kops delete cluster --name madhav.k8s.local --yes
kubectl get nodes


# create pods, list pods, delete pods, label pods, describe pods, logs pods, exec into pods

kubectl run pod-1 --image=nginx

vim pod.yaml
kubectl create -f pod.yaml
kubectl apply -f pod.yaml
kubectl get pods
kubectl get pod
kubectl get po
kubectl get pods pod-1 -o wide
kubectl get pods -o wide
kubectl get pods -o json
kubectl get pods -o yaml
kubectl get pods --show-labels
kubectl get pods -l env=dev
kubectl get pods -l env!=dev
kubectl get pods -l env in (dev,prod)
kubectl get pods -l env notin (dev,prod)

kubectl delete pods pod-1
kubectl delete pods --all
kubectl delete pods -l env=dev

kubectl label pods pod-1 env=dev
kubectl label pods pod-1 env=prod --overwrite

kubectl describe pods pod-1
kubectl describe pods

kubectl logs pod-1
kubectl logs pod-1 -f
kubectl logs pod-1 --tail 10
kubectl logs pod-1 --since=1h
kubectl logs pod-1 --until=2024-06-30T12:00:00
kubectl logs pod-1 --timestamps
kubectl logs pod-1 --details

kubectl exec -it pod-1 -- bash
kubectl exec -it pod-1 -c ctn1 -- bash
kubectl exec -it pod-1 -- ls /usr/share/nginx/html

#Pod exposure commands:
kubectl expose pod pod-1 --port=80 --target-port=80 --type=NodePort
kubectl create -f service.yaml
kubectl apply -f service.yaml
kubectl get services
kubectl get svc
kubectl get svc -o wide
kubectl get svc -o yaml
kubectl get svc -o json
kubectl get svc -l env=dev
kubectl delete svc svc1
kubectl describe svc svc1

