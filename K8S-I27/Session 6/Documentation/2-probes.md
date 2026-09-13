  # Liveness Probe and Readiness Probes

# Liveness Probe & Readiness Probe - Interview Q&A

## **What are Probes?**

Probes are Kubernetes health checks that monitor the status of containers. They help Kubernetes determine if a container is running properly and ready to receive traffic.

---

## **LIVENESS PROBE**

### **What is a Liveness Probe?**

A Liveness Probe checks if a container is still aliive/running. If the probe fails, Kubernetes assumes the container is dead and restarts it.

### **Why do we use Liveness Probe?**

1. **Auto-recovery** - Automatically restarts unhealthy containers
2. **Deadlock detection** - Detects containers stuck in infinite loops
3. **Application crash recovery** - Restarts crashed applications
4. **High availability** - Ensures pods are always in a healthy state


### **Types of Liveness Probes:**

1. **HTTP GET Probe**
   ```yaml
   livenessProbe:
     httpGet:
       path: /health
       port: 8080
     initialDelaySeconds: 30
     periodSeconds: 10
   ```

2. **TCP Socket Probe**
   ```yaml
   livenessProbe:
     tcpSocket:
       port: 5432
     initialDelaySeconds: 15
     periodSeconds: 20
   ```

3. **Exec Probe** (run command inside container)
   ```yaml
   livenessProbe:
     exec:
       command:
       - /bin/sh
       - -c
       - ps aux | grep myapp
     initialDelaySeconds: 20
     periodSeconds: 10
   ```

### **Liveness Probe Parameters:**
# Probe Parameters - Definitions

**initialDelaySeconds** --- How long (in seconds) k8s to wait after container starts before running the first health check.

**periodSeconds** --- How often (in seconds) Kubernetes repeats the health check

**timeoutSeconds** --- How long (in seconds) to wait for a response before marking the check as failed. Example: `2` means if no response in 2 seconds, it's a failure.

**successThreshold** --- How many consecutive successful checks are needed to mark the container as healthy. Example: `1` means 1 successful check = container is healthy.

**failureThreshold** --- How many consecutive failed checks before taking action (restart for liveness, remove from service for readiness). Example: `3` means 3 failures in a row = trigger action.

# ex:
livenessProbe:
  httpGet:
    path: /health
    port: 8080
  initialDelaySeconds: 30    # Wait 30 sec, then start checking
  periodSeconds: 10          # Check every 10 seconds
  timeoutSeconds: 2          # Wait max 2 sec for response
  successThreshold: 1        # 1 success = healthy
  failureThreshold: 3        # 3 failures = restart container

---

==================================================================================

## **READINESS PROBE**

### **What is a Readiness Probe?**

A Readiness Probe checks if a container is ready to receive traffic. If the probe fails, Kubernetes removes the pod from the service load balancer but does NOT restart it.

### **Why do we use Readiness Probe?**

1. **Traffic control** - Ensures only ready pods receive traffic
2. **Graceful startup** - Waits for application initialization
3. **Dependency check** - Verifies dependencies (DB, cache) are available
4. **Prevents errors** - Prevents sending requests to unprepared containers

### **Where do we use Readiness Probe?**

- Web applications starting up
- Applications waiting for database connections
- Microservices dependent on other services
- Applications with warm-up time

### **Types of Readiness Probes:**

1. **HTTP GET Probe**
   ```yaml
   readinessProbe:
     httpGet:
       path: /ready
       port: 8080
     initialDelaySeconds: 10
     periodSeconds: 5
   ```

2. **TCP Socket Probe**
   ```yaml
   readinessProbe:
     tcpSocket:
       port: 3306
     initialDelaySeconds: 5
     periodSeconds: 10
   ```

3. **Exec Probe**
   ```yaml
   readinessProbe:
     exec:
       command:
       - /bin/sh
       - -c
       - curl localhost:8080/api/ready
     initialDelaySeconds: 15
     periodSeconds: 5
   ```


## **Key Differences: Liveness vs Readiness Probe**

| Feature | Liveness Probe | Readiness Probe |
|---------|---|---|
| **Purpose** | Check if container is alive | Check if container is ready |
| **On Failure** | Restarts the container | Removes from service (no restart) |
| **Use Case** | Detect deadlocks, crashes | Detect startup delays, dependencies |
| **Timing** | Runs continuously | Runs continuously |
| **Impact** | Pod lifecycle | Traffic routing |

---

## **Complete Example with Both Probes:**

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: probes-demo
spec:
  containers:
  - name: myapp
    image: myapp:latest
    ports:
    - containerPort: 8080
    
    # Liveness Probe - Restart if dead
    livenessProbe:
      httpGet:
        path: /health
        port: 8080
      initialDelaySeconds: 30
      periodSeconds: 10
      failureThreshold: 3
    
    # Readiness Probe - Remove from service if not ready
    readinessProbe:
      httpGet:
        path: /ready
        port: 8080
      initialDelaySeconds: 10
      periodSeconds: 5
      failureThreshold: 2
```

---

## **Best Practices:**

1. **Always use both probes** - For production applications
2. **Set appropriate delays** - Avoid premature probe failures
3. **Use lightweight checks** - Minimize performance impact
4. **Monitor probe metrics** - Track probe success/failure rates
5. **Different endpoints** - Use different paths for liveness and readiness