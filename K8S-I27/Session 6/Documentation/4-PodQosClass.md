# Pod QoS Class - Interview Q&A

## **What is Pod QoS Class?**

QoS (Quality of Service) Class is a Kubernetes feature that prioritizes pod scheduling and eviction. It determines how Kubernetes treats pods when resources (CPU, memory) are limited or during node pressure situations.

## **Why do we use QoS Classes?**

1. **Resource prioritization** - Determines which pods get resources first
2. **Fair resource allocation** - Prevents resource hogging
3. **Pod eviction strategy** - Controls which pods are killed during resource scarcity
4. **Application reliability** - Protects critical applications

## **Three QoS Classes:**

### **1. Guaranteed (Highest Priority)**

**Criteria:**
- Pod has `requests` AND `limits` set
- `requests = limits` for both CPU and memory

**Behavior:**
- Never evicted (unless node is down)
- Gets reserved resources
- Best for critical applications

**Example:**
```yaml
containers:
- name: app
  resources:
    requests:
      memory: "256Mi"
      cpu: "250m"
    limits:
      memory: "256Mi"
      cpu: "250m"
```

---

### **2. Burstable (Medium Priority)**

**Criteria:**
- Pod has `requests` set
- `limits` > `requests` OR only limits set (no requests)

**Behavior:**
- Can use more resources if available
- Evicted before Guaranteed pods
- Can burst above requests
- For most regular applications

**Example:**
```yaml
containers:
- name: app
  resources:
    requests:
      memory: "128Mi"
      cpu: "100m"
    limits:
      memory: "512Mi"
      cpu: "500m"
```

---

### **3. BestEffort (Lowest Priority)**

**Criteria:**
- No `requests` or `limits` set

**Behavior:**
- Evicted first during resource scarcity
- Uses whatever resources are available
- For non-critical, flexible workloads
- No guaranteed resources

**Example:**
```yaml
containers:
- name: app
  # No resources section at all
```

---

## **QoS Class Comparison Table:**

| Class            | Requests | Limits                | Priority | Eviction | Use Case |
|-------           |----------|--------               |----------|----------|----------|
| **Guaranteed**   | Required | Required (= requests) | Highest  | Never    | Critical app(databases, services)

| **Burstable**    | Required | Optional (> requests) | Medium   | 2nd      | Regular apps (web servers, APIs) 

| **BestEffort** | None       | None                  | Lowest   | 1st      | Non-critical (batch jobs, tests) 

---

## **How Kubernetes Assigns QoS Class:**

Kubernetes **automatically** assigns the QoS class based on your resource specification. You don't explicitly set it—it's calculated.

```bash
# Check QoS class of a pod
kubectl describe pod <pod-name>
# Look for: QoS Class: Guaranteed / Burstable / BestEffort
```

---

## **Eviction Order (When Node Runs Out of Resources):**

1. **First evicted:** BestEffort pods
2. **Second evicted:** Burstable pods (with highest resource usage)
3. **Last evicted:** Guaranteed pods

---

## **Best Practices:**

1. **Critical apps** → Use Guaranteed class
2. **Regular apps** → Use Burstable class
3. **Avoid BestEffort** → For important workloads
4. **Always set requests** → At minimum for resource planning
5. **Set appropriate limits** → To prevent resource hogging