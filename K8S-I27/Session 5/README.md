# K8S Volumes Concept

wiki: https://kubernetes.io/docs/concepts/storage/persistent-volumes/#access-modes

In the CLI, the access modes are abbreviated to:
RWO - ReadWriteOnce
ROX - ReadOnlyMany
RWX - ReadWriteMany
RWOP - ReadWriteOncePod


PV vs PVC Comparison
Aspect	    PV (PersistentVolume)	PVC (PersistentVolumeClaim)
What	    Storage resource	    Request for storage
Created by	Admin	                Developer/App
Lifecycle	Independent	            Bound to namespace
Access Modes Defined on PV	        Requested in PVC

Quick Reference: Access Modes by Storage Type
Storage Type	RWO	ROX	RWX
hostPath	✓	✓	✓
NFS     	✓	✓	✓
AWS EBS	    ✓	✗	✗
Azure Disk	✓	✗	✗
GCP PD	    ✓	✗	✗
Ceph RBD	✓	✗	✗
Choose your access mode based on your use case:

Single pod = RWO
Multiple read-only pods = ROX
Multiple read-write pods = RWX

============================================================================================

# common ways of K8S Volume creation

# 1. Static provisioning

You manually create the disk and PV:

Disk
 ↓
PV
 ↓
PVC
 ↓
Pod
 ↓
Container

You explicitly create:

disk
persistent-volume.yml
persistent-volume-claim.yml
pod/deployment.yml

# 2. Dynamic provisioning — recommended/default in most cloud Kubernetes setups

You normally don't manually create the PV.

Instead:

StorageClass
      │
      ▼
    PVC
      │
      ▼
 Kubernetes provisioner
      │
      ▼
Cloud Disk automatically created
      │
      ▼
    PV automatically created
      │
      ▼
     Pod
      │
      ▼
 Container

For example, on GKE:

PVC
 │
 ▼
StorageClass
 │
 ▼
GKE Persistent Disk CSI Driver
 │
 ├── Creates GCP Persistent Disk
 │
 └── Creates/binds PV
          │
          ▼
         Pod
          │
          ▼
      /data mount
          │
          ▼
      Container