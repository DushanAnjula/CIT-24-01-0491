# Practical Lab Sheet — Kubernetes Fundamentals with Minikube

## Directory Structure
```
lab6/
├── k8s/
│   ├── api-deployment.yaml
│   ├── api-service.yaml
│   ├── broken-pod.yaml
│   ├── cache-deployment.yaml
│   ├── cache-service.yaml
│   ├── deployment-frontend.yaml
│   ├── pod-frontend.yaml
│   ├── postgres-service.yaml
│   ├── postgres-statefulset.yaml
│   └── service-frontend.yaml
├── screenshots/
│   ├── task-1.png
│   ├── task-2.png
│   ├── task-3.png
│   ├── task-4.png
│   ├── task-5.png
│   ├── task-6.png
│   ├── task-7.1.png
│   ├── task-7.2.png
│   ├── task-8.png
│   ├── task-9.png
│   └── task-10.png
├── answers.md
└── README.md
```

---


### Part 1: Cluster Architecture

Inspected the Minikube cluster control plane and worker node components running in the `kube-system` namespace.
![Task 1](screenshots/task-1.png)

#### Control Plane vs Worker Node Mapping

| Pod Name                         	| Cluster Component  	| Role / Layer                                               	|
|----------------------------------	|--------------------	|------------------------------------------------------------	|
| coredns-7d764666f9-x27vp         	| CoreDNS            	| Cluster DNS service for internal name resolution.          	|
| etcd-minikube                    	| etcd               	| Control Plane: Key-value store for all cluster state/data. 	|
| kube-apiserver-minikube          	| API Server         	| Control Plane: Exposes K8s API, hub for all communication. 	|
| kube-controller-manager-minikube 	| Controller Manager 	| Control Plane: Runs control loops (e.g., node, replica).   	|
| kube-proxy-fcfbh                 	| kube-proxy         	| Worker Node: Network proxy & load balancer on each node.   	|
| kube-scheduler-minikube          	| Scheduler          	| Control Plane: Assigns new Pods to worker nodes.           	|
| storage-provisioner              	| Minikube Storage   	| Local dynamic volume provisioning controller.              	|

---

### Part 2: First Standalone Pod

Deployed a standalone static Nginx web server using `pod-frontend.yaml` and verified connectivity through port-forwarding.
![Task 2](screenshots/task-2.png)

---

### Part 3: Deployments & Self-Healing

Upgraded the frontend to a Deployment with 3 replicas (`deployment-frontend.yaml`) and verified self-healing by manually deleting a Pod.
![Task 3](screenshots/task-3.png)

---

### Part 4: Horizontal Scaling

Scaled the frontend Deployment up to 5 replicas and then down to 2 replicas using `kubectl scale`.
![Task 4](screenshots/task-4.png)

---

### Part 5: Exposing Applications with Services

Exposed the frontend Deployment externally via a NodePort Service (`service-frontend.yaml`) without needing temporary port-forwarding.
![Task 5](screenshots/task-5.png)

---

### Part 6: Rolling Updates & Rollbacks

Executed an automated zero-downtime rolling update to `nginx:1.27-alpine` and performed a rollback using `kubectl rollout undo`.
![Task 6](screenshots/task-6.png)

---

### Part 7: Multi-Tier Architecture Deployment

Deployed all 4 application tiers concurrently:

* **Frontend:** Nginx Deployment (NodePort)
* **API:** `kennethreitz/httpbin` Deployment (ClusterIP)
* **Cache:** `redis:7-alpine` Deployment (ClusterIP)
* **Database:** `postgres:16-alpine` StatefulSet with PersistentVolumeClaim (Headless Service)

#### Internal Connectivity Test

Verified DNS resolution and cross-tier connectivity using a temporary `busybox` debug Pod.
![Task 7](screenshots/task-7.1.png)
![Task 7](screenshots/task-7.2.png)

---

### Part 8: Persistent Storage Verification

Created sample data in PostgreSQL (`postgres-0`), force-deleted the Pod, and verified that data persisted across Pod regeneration via the dynamic PVC.
![Task 8](screenshots/task-8.png)

---

### Part 9: Troubleshooting & Observability

Enabled `metrics-server` for cluster resource metrics and intentionally deployed `broken-pod.yaml` with an invalid image tag to demonstrate pod diagnostics.
![Task 9](screenshots/task-9.png)

---

### Part 10: Teardown & Clean Cluster State

Cleaned up all created resources and confirmed the cluster returned to an empty default state.
![Task 10](screenshots/task-10.png)

---

## Checkpoint Answers

All explanations for Checkpoints Q1 through Q9 are in [`answers.md`](https://www.google.com/search?q=./answers.md).


