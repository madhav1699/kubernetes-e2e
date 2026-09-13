
======================================================================================

# ConfigMAps and Secrets

# ConfigMaps - Interview Q&A
## **What are ConfigMaps?**

ConfigMaps are Kubernetes objects that store non-confidential configuration data in key-value pairs. They decouple configuration from application code, allowing you to manage application configuration s
eparately.

## **Why do we use ConfigMaps?**

1. **Separation of concerns** - Keep configuration separate from code
2. **Reusability** - Same ConfigMap can be used by multiple pods
3. **Flexibility** - Change configuration without rebuilding container images
4. **Environment-specific configs** - Different configurations for dev, staging, prod

## **Where do we use ConfigMaps?**

- Database connection strings
- Application settings (log levels, timeouts, ports)
- Feature flags
- Properties files
- API endpoints
- Configuration files (nginx.conf, app.properties, etc.)

## **Types/Ways to create ConfigMaps:**

1. **From literals** (key-value pairs)
   ```bash
   kubectl create configmap mycm --from-literal=key1=value1 --from-literal=key2=value2
   ```

2. **From files**
   ```bash
   kubectl create configmap mycm --from-file=config.properties
   ```
From env file
# env file format (app.env):
    # DATABASE_URL=postgres://localhost:5432
    # LOG_LEVEL=info
    # API_TIMEOUT=30

kubectl create configmap mycm --from-env-file=app.env

3. **From directories**
   ```bash
   kubectl create configmap mycm --from-file=/path/to/dir
   ```

4. **From YAML manifest** (declarative)
   ```yaml
   apiVersion: v1
   kind: ConfigMap
   metadata:
     name: mycm
   data:
     key1: value1
     key2: value2
   ```

## **How pods use ConfigMaps:**

- **As environment variables**
- **As mounted volumes** (files in pod filesystem)
- **As command-line arguments**

---
====================================================================================

# Secrets - Interview Q&A

## **What are Secrets?**

Secrets are Kubernetes objects that store sensitive data in key-value pairs (base64 encoded). They are designed to hold confidential information and keep it separate from the application code and configuration.

## **Why do we use Secrets?**

1. **Security** - Keep sensitive data separate from application code
2. **Confidentiality** - Base64 encoded by default (can use encryption at rest)
3. **Reusability** - Same Secret can be used by multiple pods
4. **Easy updates** - Change credentials without rebuilding images
5. **RBAC control** - Control who can access sensitive data

## **Where do we use Secrets?**

- Database passwords
- API keys and tokens
- SSH keys
- TLS/SSL certificates
- OAuth tokens
- Docker registry credentials
- SSH/private keys

## **Types of Secrets:**

### **1. Opaque Secrets** (default - base64 encoded)
```bash
kubectl create secret generic mysecret --from-literal=username=admin --from-literal=password=pass123
```

### **2. From files**
```bash
kubectl create secret generic mysecret --from-file=ssh-key=/path/to/key
```

### **3. From env file**
```bash
# secret.env format:
# DB_PASSWORD=mypassword123
# API_KEY=abc123xyz

kubectl create secret generic mysecret --from-env-file=secret.env
```

### **4. Docker Registry Credentials** (docker-json type)
```bash
kubectl create secret docker-registry mydockersecret \
  --docker-server=myregistry.com \
  --docker-username=user \
  --docker-password=pass \
  --docker-email=user@example.com
```

### **5. TLS/SSL Certificates** (tls type)
```bash
kubectl create secret tls my-tls-secret \
  --cert=path/to/cert.pem \
  --key=path/to/key.pem
```

### **6. Service Account Token** (built-in - auto-created)
Automatically created for each service account.

### **7. From YAML manifest** (declarative)
```yaml
apiVersion: v1
kind: Secret
metadata:
  name: mysecret
type: Opaque
data:
  username: YWRtaW4=        # base64 encoded "admin"
  password: cGFzczEyMw==    # base64 encoded "pass123"
```

## **How pods use Secrets:**

- **As environment variables**
- **As mounted volumes** (files in pod filesystem)
- **As image pull secrets** (for private registries)
- **As service account tokens**

## **Key Differences: ConfigMaps vs Secrets**

| Feature | ConfigMaps | Secrets |
|---------|-----------|---------|
| **Data Type** | Non-sensitive config | Sensitive data |
| **Encoding** | Plain text | Base64 encoded |
| **Size Limit** | 1MB | 1MB |
| **Use Case** | Settings, flags | Passwords, keys |
| **Access Control** | RBAC | RBAC (more restrictive) |