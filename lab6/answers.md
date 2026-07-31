# Checkpoint Answers

Answers to Checkpoints Q1 through Q9 from the Kubernetes lab.

---

## Q1. Difference between the control plane and a worker node

**Control Plane** — the "brain" of the Kubernetes cluster. It makes global decisions (e.g., scheduling pods), detects events, and maintains the desired cluster state (API server, scheduler, etcd, controller manager).

**Worker Node** — the "muscles" of the cluster. It hosts running workloads (Pods) and contains execution services like kubelet, kube-proxy, and the container runtime to manage containerized applications.

---

## Q2. Does the Pod IP change after delete and recreate?

> **Command:** `kubectl delete pod frontend`, then recreate from the same manifest and check with `kubectl get pods -o wide`.

Yes, the IP address changed. Pods are inherently **ephemeral** and temporary execution units. They are not given static IP addresses; when a Pod is deleted and recreated, Kubernetes provisions a brand-new IP address dynamically from the cluster's Pod CIDR range.

---

## Q3. What Kubernetes did when the Pod was deleted (control-loop model)

Using **Desired State → Controller watches → Actual State → Gap Detected → Reconcile**:

1. **Desired State:** Deployment manifest specifies `replicas: 3`.
2. **Actual State Changed:** A Pod is deleted, reducing the running count to 2.
3. **Gap Detected:** ReplicaSet Controller observes a mismatch between Desired State (3) and Actual State (2).
4. **Reconcile:** The Controller Manager issues an API request to schedule a brand-new Pod, bringing the running count back to 3, satisfying the control loop.

---

## Q4. Why the frontend can be scaled independently of the database

Because Kubernetes enforces a decoupled, microservices-based architecture. The frontend and database tiers are separate independent Deployments/StatefulSets. The frontend interacts with backend tiers across defined network boundaries (Services), allowing us to scale CPU/memory compute on the web frontend horizontally without altering or disrupting the database instances.

---

## Q5. Port-forward vs Service access

**Direct Port-Forward:** Creates a temporary, raw tunnel directly from your local machine to a single specific Pod. If that Pod dies or terminates, the connection permanently breaks.

**Kubernetes Service:** Provides a stable, persistent IP address, DNS name, and load balancer across an ever-changing pool of Pods. Services route traffic using selector labels, enabling automatic traffic redirection to new healthy Pods whenever old ones are recreated or dynamic IPs change.

---

## Q6. Why this update-and-rollback is hard with Docker Compose

Docker Compose handles single-host container management and requires manually stopping/restarting containers during updates, causing downtime unless complex proxy configurations exist. Kubernetes Deployment manages automated **zero-downtime rolling updates** natively: it replaces old Pods with new ones incrementally, monitors health probes, and supports one-command automated rollbacks if an error occurs.

---

## Q7. Deployment vs StatefulSet (Stateless vs Stateful)

**Deployments (Frontend / API):** designed for stateless application tiers. Pods are interchangeable, receive random persistent hash suffix names, scale easily, and maintain no individual unique state or persistent local disk storage.

**StatefulSet (Database):** designed for stateful applications requiring persistence. It guarantees deterministic sticky identities, ordered operational deployment/updates, and stable association with persistent storage across restarts.

---

## Q8. Would the data have survived without a PersistentVolumeClaim?

No, the data would **not** have survived. If deployed as a plain Deployment without persistent volume claims, the database writes would exist solely within the container's temporary writable layer. Deleting the Pod would permanently purge that local container file system. The PersistentVolumeClaim ensures storage lifecycles are detached from container Pod lifecycles.

---

## Q9. Broken Pod status and what it means

> **Status:** `ImagePullBackOff`

It is directly related to `Pending` / `CrashLoopBackOff`. `ErrImagePull` indicates that the container runtime failed to download the requested image tag from the registry. Kubernetes then transitions into `ImagePullBackOff`, applying an exponential backoff delay before re-attempting image downloads.
