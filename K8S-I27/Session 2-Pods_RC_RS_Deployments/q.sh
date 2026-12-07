# ============================================================
# Session 2: Kubernetes Pods, RC, ReplicaSet and Deployment
# ============================================================

# ------------------------------------------------------------
# Topic 1: Kubernetes Fundamentals
# ------------------------------------------------------------
# 1. What is Kubernetes?
# 2. What problems does Kubernetes solve?
# 3. What is a Kubernetes cluster?
# 4. What is the difference between a Kubernetes master/control plane and a worker node?
# 5. What are the main control-plane components?
# 6. What are the main node components?
# 7. What is kubectl?
# 8. What is a Kubernetes object or resource?

# ------------------------------------------------------------
# Topic 2: Pod
# ------------------------------------------------------------
# 1. What is a Pod?
# 2. Why is a Pod the smallest deployable unit in Kubernetes?
# 3. Can a Pod contain multiple containers?
# 4. What is a sidecar container?
# 5. What is a pod template?
# 6. What is the difference between a Pod and a container?
# 7. What is a Pod IP address?
# 8. What happens to a Pod IP when a Pod is recreated?
# 9. What is the difference between a restart and recreation of a Pod?
# 10. What is the Pod lifecycle?
# 11. What is a container restart policy?
# 12. What restart policies are available for Pods?
# 13. What is the default restart policy for a Pod?

# ------------------------------------------------------------
# Topic 3: Pod Creation
# ------------------------------------------------------------
# 1. Which two ways can a Pod be created?
# 2. How do you create a Pod imperatively using kubectl run?
# 3. How do you create a Pod declaratively using YAML?
# 4. What is the difference between kubectl create and kubectl apply?
# 5. What is apiVersion in a Pod manifest?
# 6. What is kind in a Pod manifest?
# 7. What is metadata in a Pod manifest?
# 8. What is spec in a Pod manifest?
# 9. What is the purpose of the Pod template metadata and spec sections?

# ------------------------------------------------------------
# Topic 4: Pod Metadata and Labels
# ------------------------------------------------------------
# 1. What is a label in Kubernetes?
# 2. What is the difference between a label and an annotation?
# 3. How do you add labels to a Pod?
# 4. How do you list Pods using a label selector?
# 5. What is an equality-based label selector?
# 6. What is a set-based label selector?
# 7. How do you add, update, and remove labels using kubectl?
# 8. What is the difference between metadata labels and spec selector fields?

# ------------------------------------------------------------
# Topic 5: Images and Containers
# ------------------------------------------------------------
# 1. What is a container image?
# 2. What is image in a Kubernetes Pod manifest?
# 3. What is an image tag?
# 4. What is the difference between nginx and nginx:latest?
# 5. What is imagePullPolicy?
# 6. What are the possible image pull policy values?
# 7. What happens if an image cannot be pulled?
# 8. How do you specify one or multiple containers in a Pod?

# ------------------------------------------------------------
# Topic 6: Ports
# ------------------------------------------------------------
# 1. What is containerPort in a Pod manifest?
# 2. Does containerPort publish or expose the container port by itself?
# 3. What is the difference between containerPort and port?
# 4. What is targetPort?
# 5. What is the difference between targetPort and containerPort?
# 6. What is hostPort?
# 7. Which TCP and UDP protocols can be used for container ports?
# 8. What is port in a Kubernetes Service?

# ------------------------------------------------------------
# Topic 7: Namespace
# ------------------------------------------------------------
# 1. What is a namespace in Kubernetes?
# 2. Why are namespaces used?
# 3. How do you create a namespace?
# 4. How do you create resources in a namespace?
# 5. How do you list resources from all namespaces?
# 6. How do you set a namespace for the current kubectl context?
# 7. What is the default namespace?
# 8. What happens to resources inside a namespace when the namespace is deleted?
# 9. Can a Pod in one namespace communicate with a Pod in another namespace?

# ------------------------------------------------------------
# Topic 8: Pod Commands and Troubleshooting
# ------------------------------------------------------------
# 1. How do you list, describe, and delete Pods?
# 2. How do you view Pod logs?
# 3. How do you view logs for a specific container in a Pod?
# 4. How do you execute a shell inside a running Pod?
# 5. How do you execute a command in a specific container?
# 6. What is the difference between /bin/bash and /bin/sh?
# 7. How do you troubleshoot a Pod that is not running?
# 8. What is the difference between pending, running, succeeded, failed, and unknown Pod phases?
# 9. What does CrashLoopBackOff mean?
# 10. What does ImagePullBackOff mean?

# ------------------------------------------------------------
# Topic 9: Replication Controller
# ------------------------------------------------------------
# 1. What is a ReplicationController?
# 2. What is the purpose of a ReplicationController?
# 3. What is the apiVersion of a ReplicationController?
# 4. What is replicas in a ReplicationController?
# 5. What is selector in a ReplicationController?
# 6. What is template in a ReplicationController?
# 7. How does a ReplicationController maintain the desired number of Pods?
# 8. What happens when a ReplicationController Pod is deleted manually?
# 9. What happens when replicas is increased or decreased?
# 10. How do you scale a ReplicationController?
# 11. What is the difference between a ReplicationController and a ReplicaSet?
# 12. Why is the ReplicationController considered older than the ReplicaSet?

# ------------------------------------------------------------
# Topic 10: ReplicaSet
# ------------------------------------------------------------
# 1. What is a ReplicaSet?
# 2. What is the purpose of a ReplicaSet?
# 3. What is the apiVersion of a ReplicaSet?
# 4. What is the difference between spec.selector and spec.template.metadata.labels?
# 5. What is matchLabels in a ReplicaSet?
# 6. What is the difference between equality-based and set-based selectors?
# 7. How does a ReplicaSet create replacement Pods?
# 8. What happens if a Pod matching the selector exists outside the ReplicaSet template name?
# 9. How do you scale a ReplicaSet?
# 10. How do you update the container image in a ReplicaSet?
# 11. What is the difference between rolling updates and direct ReplicaSet Pod updates?
# 12. Should a Deployment or a ReplicaSet be used directly in production?

# ------------------------------------------------------------
# Topic 11: Deployment
# ------------------------------------------------------------
# 1. What is a Deployment?
# 2. What is the purpose of a Deployment?
# 3. What is the apiVersion of a Deployment?
# 4. What does a Deployment manage?
# 5. What is the relationship between Deployment, ReplicaSet, and Pod?
# 6. What happens when a Deployment is created?
# 7. How do you scale a Deployment?
# 8. What is a rolling update in Kubernetes?
# 9. What is the difference between rolling update and recreate strategy?
# 10. What are maxSurge and maxUnavailable?
# 11. How do you update an application image in a Deployment?
# 12. How do you check Deployment rollout status?
# 13. How do you view Deployment rollout history?
# 14. How do you rollback a Deployment?
# 15. How do you rollback to a specific revision?
# 16. What is a Deployment revision?
# 17. How do you pause and resume a Deployment?
# 18. How do you restart a Deployment?
# 19. What happens to the old ReplicaSet after a successful Deployment update?

# ------------------------------------------------------------
# Topic 12: Comparison and Interview Scenarios
# ------------------------------------------------------------
# 1. What is the difference between a Pod, ReplicationController, ReplicaSet, and Deployment?
# 2. What is the recommended Kubernetes workload for stateless applications?
# 3. What is the difference between declarative and imperative management?
# 4. What is desired state in Kubernetes?
# 5. What is reconciliation in Kubernetes?
# 6. What is a controller?
# 7. What happens if the Pod template labels do not match the controller selector?
# 8. How do you troubleshoot a Deployment that is not creating the expected number of Pods?
# 9. How do you delete a workload and all of its Pods safely?