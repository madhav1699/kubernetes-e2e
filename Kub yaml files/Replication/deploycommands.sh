
# kubectl create -f deploy.yml
# kubectl apply -f deploy.yml
# kubectl get deployment
# kubectl get deploy 
# kubectl get deploy -o wide
# kubectl describe deploy dp-1
# kubectl delete deploy dp-1
# kubectl delete deploy --all
# kubectl scale deploy dp-1 --replicas=5

# kubectl set image deploy dp-1 ctn1=nginx:1.16
# kubectl rollout undo deploy dp-1
# kubectl rollout history deploy dp-1
# kubectl rollout undo deploy dp-1 -- to-revision=1
# kubectl rollout status deploy dp-1

additional commands:
# kubectl rollout restart deploy dp-1
# # kubectl rollout pause deploy dp-1
# # kubectl rollout resume deploy dp-1