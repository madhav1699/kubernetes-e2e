 # Resources and Resource Quota - Interview Q&A

## **PART 1: RESOURCES (Requests & Limits)**

### **What are Resources?**

Resources are CPU and memory specifications that define how much compute power each container needs and is allowed to use. They consist of **requests** (minimum needed) and **limits** (maximum allowed).

### **Why do we use Resources?**

1. **Optimal scheduling** - Kubernetes schedules pods on nodes with enough capacity
2. **Fair allocation** - Prevents one pod from consuming all node resources
3. **QoS class assignment** - Determines pod priority and eviction order
4. **Resource planning** - Helps calculate cluster capacity
5. **Performance** - Ensures predictable application performance

### **Where do we use Resources?**

- Production deployments (all pods should have resources)
- Multi-tenant clusters
- Budget-constrained environments
- Applications with variable load patterns

### **Types of Resource Specifications:**

#### **1. CPU Resources**
- Measured in CPU cores (millicores)
- `1` = 1 full CPU core
- `100m` = 0.1 CPU core = 100 millicores
- `500m` = half a CPU core

```yaml
resources:
  requests:
    cpu: "250m"      # Needs minimum 250 millicores
  limits:
    cpu: "500m"      # Can use max 500 millicores
```

#### **2. Memory Resources**
- Measured in bytes
- `M` = Megabyte, `G` = Gigabyte, `Mi` = Mebibyte, `Gi` = Gibibyte
- `256Mi` = 256 Mebibytes
- `1Gi` = 1 Gibibyte

```yaml
resources:
  requests:
    memory: "128Mi"     # Needs minimum 128 MB
  limits:
    memory: "256Mi"     # Can use max 256 MB
```

### **Complete Resource Example:**

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: myapp
spec:
  replicas: 3
  template:
    spec:
      containers:
      - name: app
        image: myapp:latest
        resources:
          requests:
            cpu: "100m"
            memory: "128Mi"
          limits:
            cpu: "500m"
            memory: "512Mi"
```

### **Key Differences: Requests vs Limits**

| Aspect | Requests | Limits |
|--------|----------|--------|
| **Purpose** | Minimum resources needed | Maximum resources allowed |
| **Scheduling** | Used for pod placement | Not used for scheduling |
| **Guarantee** | Reserved on node | Soft limit (can be exceeded) |
| **Eviction** | Can be evicted if needed | Pod killed if exceeded |
| **Use Case** | Capacity planning | Resource protection |

---

## **PART 2: RESOURCE QUOTA**

### **What is Resource Quota?**

Resource Quota is a Kubernetes object that limits total resource consumption within a namespace. It prevents teams/namespaces from using more than their allocated share.

### **Why do we use Resource Quota?**

1. **Multi-team fairness** - Ensures fair resource distribution
2. **Cost control** - Limits spending per namespace/team
3. **Cluster stability** - Prevents resource exhaustion
4. **Namespace isolation** - Each namespace gets fixed quota
5. **Policy enforcement** - Enforces resource governance

### **Where do we use Resource Quota?**

- Multi-tenant clusters
- Shared Kubernetes clusters
- Organizations with budget constraints
- Environments with many teams/projects

### **Types of Resource Quotas:**

#### **1. Compute Resource Quota** (CPU & Memory)
```yaml
apiVersion: v1
kind: ResourceQuota
metadata:
  name: compute-quota
  namespace: development
spec:
  hard:
    requests.cpu: "10"           # Total 10 CPU cores
    requests.memory: "20Gi"      # Total 20 GB memory
    limits.cpu: "20"             # Total limit 20 CPU cores
    limits.memory: "40Gi"        # Total limit 40 GB memory
```

#### **2. Pod Count Quota**
```yaml
apiVersion: v1
kind: ResourceQuota
metadata:
  name: pod-quota
  namespace: development
spec:
  hard:
    pods: "100"                  # Max 100 pods in namespace
    replicationcontrollers: "20" # Max 20 ReplicationControllers
    deployments.apps: "10"       # Max 10 Deployments
    statefulsets.apps: "5"       # Max 5 StatefulSets
```

#### **3. Storage Quota**
```yaml
apiVersion: v1
kind: ResourceQuota
metadata:
  name: storage-quota
  namespace: development
spec:
  hard:
    requests.storage: "500Gi"    # Total 500 GB storage
    persistentvolumeclaims: "10" # Max 10 PVCs
```

#### **4. Complete Resource Quota Example**
```yaml
apiVersion: v1
kind: ResourceQuota
metadata:
  name: full-quota
  namespace: production
spec:
  hard:
    # Compute resources
    requests.cpu: "100"
    requests.memory: "200Gi"
    limits.cpu: "200"
    limits.memory: "400Gi"
    
    # Pod counts
    pods: "500"
    replicationcontrollers: "50"
    deployments.apps: "30"
    
    # Storage
    requests.storage: "1Ti"
    persistentvolumeclaims: "50"
```

### **How Resource Quota Works:**

1. **Pod creation** → Kubernetes checks if quota available
2. **Within quota** → Pod is created
3. **Exceeds quota** → Pod creation fails (error message)
4. **Monitoring** → Check used vs available quota

```bash
# View resource quota for namespace
kubectl get resourcequota -n development
kubectl describe resourcequota compute-quota -n development

# Example output:
# Name:       compute-quota
# Namespace:  development
# Resource    Used      Hard
# --------    ----      ----
# requests.cpu    50      100
# requests.memory 60Gi    200Gi
```

---

## **PART 3: LIMIT RANGE**

### **What is Limit Range?**

LimitRange enforces minimum and maximum resource constraints on individual pods/containers within a namespace.

### **Example:**
```yaml
apiVersion: v1
kind: LimitRange
metadata:
  name: container-limit
  namespace: development
spec:
  limits:
  - type: Container
    min:
      cpu: "50m"
      memory: "64Mi"
    max:
      cpu: "2"
      memory: "1Gi"
    default:
      cpu: "500m"
      memory: "512Mi"
    defaultRequest:
      cpu: "100m"
      memory: "128Mi"
```

---

## **Complete Workflow Example:**

```yaml
# Step 1: Create ResourceQuota for namespace
apiVersion: v1
kind: ResourceQuota
metadata:
  name: team-quota
  namespace: engineering
spec:
  hard:
    requests.cpu: "50"
    requests.memory: "100Gi"
    limits.cpu: "100"
    limits.memory: "200Gi"
    pods: "200"

---

# Step 2: Create LimitRange for defaults
apiVersion: v1
kind: LimitRange
metadata:
  name: container-limits
  namespace: engineering
spec:
  limits:
  - type: Container
    min:
      cpu: "10m"
      memory: "32Mi"
    max:
      cpu: "2"
      memory: "2Gi"
    default:
      cpu: "200m"
      memory: "256Mi"

---

# Step 3: Deploy pod with resources
apiVersion: apps/v1
kind: Deployment
metadata:
  name: myapp
  namespace: engineering
spec:
  replicas: 2
  template:
    spec:
      containers:
      - name: app
        image: myapp:latest
        resources:
          requests:
            cpu: "100m"
            memory: "128Mi"
          limits:
            cpu: "500m"
            memory: "512Mi"
```

---

## **Resources vs ResourceQuota vs LimitRange**

| Feature | Resources | ResourceQuota | LimitRange |
|---------|-----------|---------------|-----------|
| **Scope** | Per container | Per namespace | Per namespace |
| **Controls** | Individual pod limits | Namespace total quota | Min/max per pod |
| **Level** | Container level | Namespace level | Pod/Container level |
| **Purpose** | Scheduler & QoS | Fair allocation & cost | Enforce standards |
| **Affects** | Pod scheduling & eviction | Pod creation | Pod defaults |

---

## **Best Practices:**

1. **Always set requests** - For proper scheduling
2. **Set appropriate limits** - To prevent resource hogging
3. **Use ResourceQuota** - In multi-tenant clusters
4. **Use LimitRange** - To enforce namespace standards
5. **Monitor usage** - Track requests vs actual usage
6. **Right-size resources** - Avoid under/over allocation
7. **Use VPA** (Vertical Pod Autoscaler) - For optimization recommendations

---

## **Common Commands:**

```bash
# View resources for a pod
kubectl get pod <pod-name> -o yaml | grep -A 5 resources

# Check quota usage in namespace
kubectl describe resourcequota -n <namespace>

# Edit resourcequota
kubectl edit resourcequota <quota-name> -n <namespace>

# Check if pod has resources defined
kubectl describe pod <pod-name> | grep -A 5 "Limits\|Requests"
```
