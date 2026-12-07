
# TLS (Self-Managed) Ingress Configuration Guide

This guide walks through setting up TLS certificates for Kubernetes Ingress using self-managed certificates.

## Step 1: Generate SSL/TLS Certificates

Execute the OpenSSL certificate generation script to create the necessary certificate files.

**Instructions:**
1. Copy the content from `opensslcert.sh` into a shell script file
2. Execute the script

**Output Files:** The script will generate the following files in the `certs/` folder:
- `prod.dmracademy.com.crt` - SSL Certificate
- `prod.dmracademy.com.csr` - Certificate Signing Request
- `prod.dmracademy.com.key` - Private Key

## Step 2: Create a Kubernetes TLS Secret

Create a secret in Kubernetes to store the certificate and key:

```bash
kubectl create secret tls prod-tls-secret \
  --cert=prod.dmracademy.com.crt \
  --key=prod.dmracademy.com.key
```

This secret will be referenced in the Ingress configuration.

## Step 3: Apply the TLS Ingress Configuration

Apply the Ingress resource that uses the TLS secret:

```bash
kubectl apply -f ingress-tls-self.yml
```

## Step 4: Configure DNS Records

After the Ingress is created and assigned a load balancer IP address:

1. Obtain the external IP address of the Ingress load balancer:
   ```bash
   kubectl get ingress
   ```

2. Add an A record in your DNS service (e.g., Route53, GoDaddy, etc.):
   - **Host:** `prod.dmracademy.com`
   - **Type:** A Record
   - **Value:** The Ingress load balancer IP address

## Step 5: Verify HTTPS Access

Access the application using the HTTPS URL:

```
https://prod.dmracademy.com
```

The connection should be secure and the certificate valid.