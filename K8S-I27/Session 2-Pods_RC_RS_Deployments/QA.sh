# ============================================================
# Session 2: Kubernetes Pods, RC, ReplicaSet and Deployment
# ============================================================

# ------------------------------------------------------------
# Topic 1: Kubernetes Fundamentals
# ------------------------------------------------------------
# 1. What is Kubernetes?
	Kubernetes is an open-source platform for deploying, scaling, and managing containerized applications.
# 2. What problems does Kubernetes solve?
	It provides automation for scheduling, scaling, healing, self-recovery, networking, configuration, and rolling updates.
# 3. What is a Kubernetes cluster?
	A cluster is a group of machines that runs Kubernetes workloads.
# 4. What is the difference between a Kubernetes master/control plane and a worker node?
	The control plane manages the cluster, while worker nodes run application Pods and provide CPU, memory, and storage.
# 5. What are the main control-plane components?
	The API server, etcd, scheduler, controller manager, and cloud controller manager are control-plane components.
# 6. What are the main node components?
	Kubelet, container runtime, and kube-proxy are main worker-node components.
# 7. What is kubectl?
	kubectl is the command-line tool used to communicate with the Kubernetes API server.
# 8. What is a Kubernetes object or resource?
	A Kubernetes object/resource is a persistent description of a desired part of the cluster, such as a Pod or Deployment.

# ------------------------------------------------------------
# Topic 2: Pod
# ------------------------------------------------------------
# 1. What is a Pod?
	A Pod is the smallest Kubernetes deployable unit and usually runs one application container, but it may run multiple containers.
# 2. Why is a Pod the smallest deployable unit in Kubernetes?
	Kubernetes schedules and manages containers inside a Pod, so the Pod is the basic unit of scheduling.
# 3. Can a Pod contain multiple containers?
	Yes. Containers in the same Pod share the Pod network namespace and can communicate using localhost.
# 4. What is a sidecar container?
	A sidecar container is a helper container that supports the main container, for example logging, monitoring, proxying, or synchronization.
# 5. What is a pod template?
	A pod template is the Pod configuration copied by a controller such as a ReplicaSet or Deployment.
# 6. What is the difference between a Pod and a container?
	A container runs an application process, while a Pod wraps one or more containers and Kubernetes scheduling/networking information.
# 7. What is a Pod IP address?
	A Pod IP is the IP address assigned to the Pod network namespace for communication between Pods.
# 8. What happens to a Pod IP when a Pod is recreated?
	A recreated Pod normally gets a new Pod IP; a container restart inside the same Pod does not change the Pod IP.
# 9. What is the difference between a restart and recreation of a Pod?
	Restarting a container restarts its process in the same Pod, while recreation removes and creates a new Pod and usually gives it a new identity and IP.
# 10. What is the Pod lifecycle?
	Pod phases are Pending, Running, Succeeded, Failed, and Unknown, with additional container states such as Waiting, Running, and Terminated.
# 11. What is a container restart policy?
	Container restartPolicy is handled at Pod level and tells Kubernetes whether a container should restart after termination.
# 12. What restart policies are available for Pods?
	The Pod restart policy values are Always, OnFailure, and Never.
# 13. What is the default restart policy for a Pod?
	The default restart policy is Always for regular Pods.

# ------------------------------------------------------------
# Topic 3: Pod Creation
# ------------------------------------------------------------
# 1. Which two ways can a Pod be created?
	Pods can be created imperatively with kubectl commands or declaratively with YAML manifests.
# 2. How do you create a Pod imperatively using kubectl run?
	Example: kubectl run pod1 --image=nginx --labels="app=swiggy,env=test".
# 3. How do you create a Pod declaratively using YAML?
	Example: kubectl apply -f pod.yml.
# 4. What is the difference between kubectl create and kubectl apply?
	kubectl create requires a resource that does not already exist; kubectl apply declares desired configuration and can create or update a resource.
# 5. What is apiVersion in a Pod manifest?
	apiVersion identifies the Kubernetes API and resource version, such as v1 for a Pod.
# 6. What is kind in a Pod manifest?
	kind names the Kubernetes resource type, such as Pod, ReplicaSet, or Deployment.
# 7. What is metadata in a Pod manifest?
	metadata contains identifying and organizational information such as name, namespace, and labels.
# 8. What is spec in a Pod manifest?
	spec contains the desired configuration of the resource, such as containers, replicas, or selector.
# 9. What is the purpose of the Pod template metadata and spec sections?
	Pod template metadata defines labels for created Pods, and template spec defines containers and other Pod settings.

# ------------------------------------------------------------
# Topic 4: Pod Metadata and Labels
# ------------------------------------------------------------
# 1. What is a label in Kubernetes?
	A label is a key-value metadata tag used to organize and select Kubernetes objects.
# 2. What is the difference between a label and an annotation?
	Labels support selectors and grouping. Annotations store non-identifying descriptive data, such as build or monitoring information.
# 3. How do you add labels to a Pod?
	Example: kubectl run pod1 --image=nginx --labels="app=swiggy,env=test" or labels in pod YAML metadata.
# 4. How do you list Pods using a label selector?
	Equality: kubectl get pods -l env=test. Set-based: kubectl get pods -l "env in (test,dev)".
# 5. What is an equality-based label selector?
	Equality-based selectors use =, ==, or !=.
# 6. What is a set-based label selector?
	Set-based selectors use in, notin, or exists.
# 7. How do you add, update, and remove labels using kubectl?
	Add: kubectl label pod pod1 env=dev. Update: kubectl label pod pod1 env=test --overwrite. Remove: kubectl label pod pod1 env-.
# 8. What is the difference between metadata labels and spec selector fields?
	metadata.labels identify an object, while spec.selector tells a controller or Service which matching objects to manage or route to.

# ------------------------------------------------------------
# Topic 5: Images and Containers
# ------------------------------------------------------------
# 1. What is a container image?
	A container image is a packaged application with its files, libraries, dependencies, and default configuration.
# 2. What is image in a Kubernetes Pod manifest?
	image specifies the image name and optional tag that Kubernetes should run in the container.
# 3. What is an image tag?
	An image tag identifies a specific image version, such as nginx:1.27.
# 4. What is the difference between nginx and nginx:latest?
	nginx and nginx:latest both use Docker Hub's latest-tag convention, but using nginx:1.27 is more predictable and repeatable.
# 5. What is imagePullPolicy?
	imagePullPolicy decides whether Kubernetes pulls the image before starting the container.
# 6. What are the possible image pull policy values?
	The supported policies are Always, IfNotPresent, and Never.
# 7. What happens if an image cannot be pulled?
	Kubernetes cannot start the container and reports an image pull error such as ErrImagePull or ImagePullBackOff.
# 8. How do you specify one or multiple containers in a Pod?
	Containers are listed in spec.containers as an array; each container needs a unique name and an image.

# ------------------------------------------------------------
# Topic 6: Ports
# ------------------------------------------------------------
# 1. What is containerPort in a Pod manifest?
	containerPort is documentation and metadata for the port on which the container application listens.
# 2. Does containerPort publish or expose the container port by itself?
	No. containerPort alone does not publish or expose the Pod port outside the cluster.
# 3. What is the difference between containerPort and port?
	containerPort is the container listening port. port is the Service listening port exposed by a Kubernetes Service.
# 4. What is targetPort?
	targetPort is the Pod/container port to which a Service forwards traffic.
# 5. What is the difference between targetPort and containerPort?
	containerPort describes the container port; targetPort tells the Service where to send traffic. They often have the same value.
# 6. What is hostPort?
	hostPort maps a container port directly to a port on the Kubernetes node, and is usually avoided unless required.
# 7. Which TCP and UDP protocols can be used for container ports?
	Kubernetes ports can use TCP, UDP, or SCTP where supported.
# 8. What is port in a Kubernetes Service?
	port is the stable virtual port exposed by the Service to cluster clients.

# ------------------------------------------------------------
# Topic 7: Namespace
# ------------------------------------------------------------
# 1. What is a namespace in Kubernetes?
	A namespace is a logical partition inside a Kubernetes cluster that separates and organizes resources.
# 2. Why are namespaces used?
	It provides separation between teams, environments, applications, and access policies.
# 3. How do you create a namespace?
	kubectl create namespace hcl or a Namespace YAML manifest.
# 4. How do you create resources in a namespace?
	Add -n hcl or set the namespace in the manifest metadata.
# 5. How do you list resources from all namespaces?
	kubectl get pods --all-namespaces or kubectl get pods -A.
# 6. How do you set a namespace for the current kubectl context?
	kubectl config set-context --current --namespace=hcl.
# 7. What is the default namespace?
	The default namespace is default, unless the current context uses another namespace.
# 8. What happens to resources inside a namespace when the namespace is deleted?
	Kubernetes deletes the namespace and its namespaced resources, subject to namespace finalizers and cleanup behavior.
# 9. Can a Pod in one namespace communicate with a Pod in another namespace?
	Yes, if network policy and cluster networking permit communication. Namespaces do not isolate network traffic by themselves.

# ------------------------------------------------------------
# Topic 8: Pod Commands and Troubleshooting
# ------------------------------------------------------------
# 1. How do you list, describe, and delete Pods?
	List: kubectl get pods. Describe: kubectl describe pod pod1. Delete: kubectl delete pod pod1.
# 2. How do you view Pod logs?
	kubectl logs pod1.
# 3. How do you view logs for a specific container in a Pod?
	kubectl logs pod1 -c ctn1.
# 4. How do you execute a shell inside a running Pod?
	kubectl exec -it pod1 -- /bin/sh or /bin/bash if Bash exists.
# 5. How do you execute a command in a specific container?
	kubectl exec -it pod1 -c ctn1 -- /bin/sh.
# 6. What is the difference between /bin/bash and /bin/sh?
	Bash is generally more feature-rich, while sh is more basic and is available in more minimal container images.
# 7. How do you troubleshoot a Pod that is not running?
	Check events and status with kubectl get pod, kubectl describe pod, kubectl logs, and kubectl get events.
# 8. What is the difference between pending, running, succeeded, failed, and unknown Pod phases?
	Pending means not scheduled or created yet. Running means at least one container is running. Succeeded means all containers completed successfully. Failed means at least one container failed. Unknown means Kubernetes cannot determine the status.
# 9. What does CrashLoopBackOff mean?
	A container repeatedly starts and exits; check application logs and container command/configuration.
# 10. What does ImagePullBackOff mean?
	Kubernetes cannot pull the container image; check image name, tag, registry credentials, and network access.

# ------------------------------------------------------------
# Topic 9: Replication Controller
# ------------------------------------------------------------
# 1. What is a ReplicationController?
	A ReplicationController is an older Kubernetes controller that maintains the desired number of matching Pod replicas.
# 2. What is the purpose of a ReplicationController?
	It creates replacement Pods if Pods fail or are deleted and removes excess Pods.
# 3. What is the apiVersion of a ReplicationController?
	ReplicationController uses apiVersion: v1.
# 4. What is replicas in a ReplicationController?
	replicas is the desired number of Pod copies.
# 5. What is selector in a ReplicationController?
	selector identifies Pods managed by the ReplicationController.
# 6. What is template in a ReplicationController?
	template defines the labels and configuration used to create new Pods.
# 7. How does a ReplicationController maintain the desired number of Pods?
	The controller compares the actual and desired Pod count and creates or deletes Pods during reconciliation.
# 8. What happens when a ReplicationController Pod is deleted manually?
	The controller detects the missing Pod and creates a replacement Pod.
# 9. What happens when replicas is increased or decreased?
	Increasing replicas creates more Pods; decreasing replicas deletes excess Pods.
# 10. How do you scale a ReplicationController?
	kubectl scale rc myrc --replicas=5.
# 11. What is the difference between a ReplicationController and a ReplicaSet?
	A ReplicationController uses a simple label selector, while a ReplicaSet supports richer set-based selectors.
# 12. Why is the ReplicationController considered older than the ReplicaSet?
	ReplicaSet is newer and has more flexible selectors; modern workloads normally use Deployments.

# ------------------------------------------------------------
# Topic 10: ReplicaSet
# ------------------------------------------------------------
# 1. What is a ReplicaSet?
	A ReplicaSet is a controller that maintains a specified number of Pod replicas.
# 2. What is the purpose of a ReplicaSet?
	It provides availability and replacement of failed or deleted Pods.
# 3. What is the apiVersion of a ReplicaSet?
	ReplicaSet uses apiVersion: apps/v1.
# 4. What is the difference between spec.selector and spec.template.metadata.labels?
	spec.selector identifies Pods that belong to the ReplicaSet; spec.template.metadata.labels must match that selector.
# 5. What is matchLabels in a ReplicaSet?
	matchLabels is an equality-based selector used to match Pod labels exactly.
# 6. What is the difference between equality-based and set-based selectors?
	Equality selectors use = or !=. Set-based selectors use in, notin, or exists.
# 7. How does a ReplicaSet create replacement Pods?
	The ReplicaSet controller creates Pods from spec.template whenever actual replicas are below the desired count.
# 8. What happens if a Pod matching the selector exists outside the ReplicaSet template name?
	The ReplicaSet may count matching Pods as replicas and will not create another Pod until the selected Pod count is below replicas.
# 9. How do you scale a ReplicaSet?
	kubectl scale rs myrs --replicas=5.
# 10. How do you update the container image in a ReplicaSet?
	Update image in spec.template.spec.containers and apply the YAML, or edit the ReplicaSet, but existing Pods are not always replaced automatically.
# 11. What is the difference between rolling updates and direct ReplicaSet Pod updates?
	A rolling update is managed by a Deployment; changing a ReplicaSet template directly does not automatically perform a safe application rollout.
# 12. Should a Deployment or a ReplicaSet be used directly in production?
	Use a Deployment for stateless applications. A ReplicaSet is normally managed internally as part of a Deployment.

# ------------------------------------------------------------
# Topic 11: Deployment
# ------------------------------------------------------------
# 1. What is a Deployment?
	A Deployment manages ReplicaSets and provides declarative application updates.
# 2. What is the purpose of a Deployment?
	It provides scaling, rolling updates, rollbacks, self-healing, and revision history.
# 3. What is the apiVersion of a Deployment?
	Deployment uses apiVersion: apps/v1.
# 4. What does a Deployment manage?
	It manages Pod replicas indirectly by creating and managing ReplicaSets.
# 5. What is the relationship between Deployment, ReplicaSet, and Pod?
	Deployment creates a ReplicaSet, and that ReplicaSet creates Pods.
# 6. What happens when a Deployment is created?
	Kubernetes creates a new ReplicaSet from the Pod template and starts the desired number of Pods.
# 7. How do you scale a Deployment?
	kubectl scale deploy mydeploy --replicas=5.
# 8. What is a rolling update in Kubernetes?
	A rolling update gradually replaces old Pods with new Pods so the application remains available.
# 9. What is the difference between rolling update and recreate strategy?
	RollingUpdate replaces Pods gradually. Recreate stops old Pods before starting new Pods, causing downtime.
# 10. What are maxSurge and maxUnavailable?
	maxSurge allows extra Pods above desired replicas during a rollout. maxUnavailable allows a number or percentage of Pods to be unavailable.
# 11. How do you update an application image in a Deployment?
	kubectl set image deploy/mydeploy ctn=nginx:1.27.
# 12. How do you check Deployment rollout status?
	kubectl rollout status deploy/mydeploy.
# 13. How do you view Deployment rollout history?
	kubectl rollout history deploy/mydeploy.
# 14. How do you rollback a Deployment?
	kubectl rollout undo deploy/mydeploy.
# 15. How do you rollback to a specific revision?
	kubectl rollout undo deploy mydeploy --to-revision=1.
# 16. What is a Deployment revision?
	A revision is a saved version of a Deployment configuration after a rollout change.
# 17. How do you pause and resume a Deployment?
	kubectl rollout pause deploy/mydeploy pauses rollout changes; kubectl rollout resume deploy/mydeploy resumes it.
# 18. How do you restart a Deployment?
	kubectl rollout restart deploy/mydeploy creates a rolling restart of the Pods.
# 19. What happens to the old ReplicaSet after a successful Deployment update?
	Old ReplicaSets are generally kept with replica count zero so the Deployment can provide rollback history.

# ------------------------------------------------------------
# Topic 12: Comparison and Interview Scenarios
# ------------------------------------------------------------
# 1. What is the difference between a Pod, ReplicationController, ReplicaSet, and Deployment?
	A Pod runs containers. A ReplicationController/ReplicaSet maintains replica counts. A Deployment manages ReplicaSets and application releases.
# 2. What is the recommended Kubernetes workload for stateless applications?
	A Deployment is recommended for stateless applications.
# 3. What is the difference between declarative and imperative management?
	Imperative management uses individual kubectl commands. Declarative management stores desired state in YAML and uses kubectl apply.
# 4. What is desired state in Kubernetes?
	Desired state is the configuration and number of resources a user declares in Kubernetes manifests.
# 5. What is reconciliation in Kubernetes?
	Reconciliation is the continuous process of comparing actual state with desired state and correcting differences.
# 6. What is a controller?
	A controller is a control-loop process that watches Kubernetes resources and takes action to achieve desired state.
# 7. What happens if the Pod template labels do not match the controller selector?
	Kubernetes rejects the resource or cannot associate created Pods with the controller because the selector and Pod template labels do not match.
# 8. How do you troubleshoot a Deployment that is not creating the expected number of Pods?
	Check rollout status, Deployment events, ReplicaSets, Pods, pod logs, image availability, resources, scheduling, and namespace configuration.
# 9. How do you delete a workload and all of its Pods safely?
	Delete the top-level workload, such as kubectl delete deploy mydeploy or kubectl delete rs myrs; Kubernetes also cleans up the Pods managed by it.
