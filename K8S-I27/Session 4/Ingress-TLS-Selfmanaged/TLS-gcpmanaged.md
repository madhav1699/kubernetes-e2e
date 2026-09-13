# TLS (GCP Managed) Ingress Configuration Guide

This guide walks through setting up TLS certificates for Kubernetes Ingress using Google Cloud Platform's managed certificate service. GCP automatically provisions and renews SSL/TLS certificates for you.

## Prerequisites

- Kubernetes cluster running on Google Kubernetes Engine (GKE)
- Domain name configured for DNS
- Appropriate IAM permissions to manage GCP resources

## Step 1: Create a GCP Managed Certificate Resource

Create a `ManagedCertificate` resource to let GCP manage your SSL/TLS certificate. This resource defines which domain(s) require certificates.

**Create a file with the following content:**

```yaml
apiVersion: compute.cnrm.cloud.google.com/v1beta1
kind: ComputeManagedSSLCertificate
metadata:
  name: test-i27academy
spec:
  managed:
    domains:
      - test.i27academy.in
```

**Apply the resource:**

```bash
kubectl apply -f managed-certificate.yml
```

**Note:** GCP will automatically manage certificate provisioning and renewal. Certificate creation may take a few minutes.

## Step 2: Create the GCP Managed TLS Ingress

Create an Ingress resource that references the GCP managed certificate.

**Example Ingress configuration (`ingress-tls-gcp-managed.yml`):**

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress 
metadata:
  name: tls-ingress-managed
  annotations:
    kubernetes.io/ingress.class: "gce"
    networking.gke.io/managed-certificates: test-i27academy
spec:
  rules:
  - host: test.i27academy.in
    http:
      paths:
      - pathType: Prefix
        path: "/"
        backend:
          service:
            name: green-service 
            port:
              number: 80
```

**Key annotations:**
- `kubernetes.io/ingress.class: "gce"` - Uses Google Cloud Load Balancer
- `networking.gke.io/managed-certificates: test-i27academy` - References the managed certificate resource

**Apply the Ingress:**

```bash
kubectl apply -f ingress-tls-gcp-managed.yml
```

## Step 3: Obtain the Load Balancer IP Address

After the Ingress is created, GCP will provision a load balancer. Retrieve the external IP address:

```bash
kubectl get ingress tls-ingress-managed
```

**Output example:**
```
NAME                    CLASS    HOSTS              ADDRESS      PORTS   AGE
tls-ingress-managed     <none>   test.i27academy.in 35.220.1.50  80      2m
```

Note the `ADDRESS` field - this is the load balancer IP address.

## Step 4: Configure DNS Records

Add an A record in your DNS provider (e.g., Route53, GoDaddy, Cloudflare, etc.) to point your domain to the load balancer IP:

1. **Log in to your DNS provider**
2. **Create/Update an A record:**
   - **Host/Name:** `test.i27academy.in`
   - **Type:** A Record
   - **Value:** The Ingress load balancer IP address (e.g., 35.220.1.50)
   - **TTL:** 300 (or lower for faster propagation)

3. **Wait for DNS propagation** (usually 5-15 minutes)

## Step 5: Verify HTTPS Access

Once DNS propagation is complete, access your application using HTTPS:

```
https://test.i27academy.in
```

**Expected result:**
- Secure HTTPS connection (green lock icon in browser)
- No certificate warnings or errors
- GCP-managed certificate automatically validated

## Advantages of GCP Managed Certificates

✓ **Automatic provisioning** - No manual certificate creation required  
✓ **Automatic renewal** - Certificates are renewed automatically before expiry  
✓ **Zero downtime** - Renewal happens without service interruption  
✓ **Simplified management** - No need to store or manage certificate files  
✓ **Integration with GCP** - Seamless integration with Google Cloud services  

## Troubleshooting

**Certificate status not showing as provisioned:**
```bash
kubectl describe managedcertificate test-i27academy
```

**Check Ingress events:**
```bash
kubectl describe ingress tls-ingress-managed
```

**View certificate details:**
```bash
gcloud compute ssl-certificates describe test-i27academy
```

## Comparison: Self-Managed vs GCP Managed

| Aspect | Self-Managed | GCP Managed |
|--------|--------------|-------------|
| Certificate Generation | Manual (OpenSSL) | Automatic |
| Renewal | Manual | Automatic |
| Storage | Secret object | GCP managed |
| Complexity | Higher | Lower |
| Cost | Free (self-hosted certs) | Included with GCP |
| Best for | Custom/flexible requirements | Simplicity & automation |