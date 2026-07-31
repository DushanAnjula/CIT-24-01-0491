**Checkpoint Q1. In your own words, explain the difference between the control plane and a worker node.**
Control Plane: The "brain" of the Kubernetes cluster. It makes global decisions (e.g., scheduling pods), detects events, and maintains desired cluster state (API server, scheduler, etcd, controller manager). 
Worker Node: The "muscles" of the cluster. It hosts running workloads (Pods) and contains execution services like kubelet, kube-proxy, and the container runtime to manage containerized applications. 

**Checkpoint Q2. Delete the pod (`kubectl delete pod frontend`), then recreate it from the same manifest and check its IP with `kubectl get pods -o wide`. Has the IP changed? Explain why, using the lecture's description of Pods as "ephemeral."**
Yes, the IP address changed. Pods are inherently ephemeral and temporary execution units. They are not given static IP addresses; when a Pod is deleted and recreated, Kubernetes provisions a brand-new IP address dynamically from the cluster's Pod CIDR range.

**Checkpoint Q3. Using the lecture's control-loop model — Desired State → Controller watches → Actual State → Gap Detected → Reconcile — describe, step by step, exactly what Kubernetes did when you deleted the pod.**

1. **Desired State:** Deployment manifest specifies replicas: 3. 
2. **Actual State** Changed: A pod is deleted, reducing running count to 2.
3. **Gap Detected:** ReplicaSet Controller observes a mismatch between Desired State (3) and Actual State (2). 
4. **Reconcile:** The Controller Manager issues an API request to schedule a brand-new pod, bringing the running pod count back to 3, satisfying the control loop.

**Checkpoint Q4. The lecture's "Applications Are Multiple Containers" slide states that each service can scale independently. Once you deploy the database tier in Part 7, why will you be able to scale the frontend without touching it?**

Because Kubernetes enforces decoupled, microservices-based architecture. The frontend and database tiers are separate independent deployments/statefulsets. The frontend interacts with backend tiers across defined network boundaries (Services), allowing us to scale CPU/memory compute on the web frontend horizontally without altering or disrupting the database instances.

**Checkpoint Q5. What is the difference between accessing a Pod directly via port-forward (Part 2) and accessing it through a Service (Part 5)? Why do Services matter, given that Pods are ephemeral and get new IPs when replaced?**

Direct Port-Forward: Creates a temporary, raw tunnel directly from your local Machine to a single specific Pod. If that Pod dies or terminates, the connection permanently breaks.  Kubernetes Service: Provides a stable, persistent IP address, DNS name, and load balancer across an ever-changing pool of Pods. Services route traffic using selector labels, enabling automatic traffic redirection to new healthy Pods whenever old ones are recreated or dynamic IPs change. 

**Checkpoint Q6. Referring to the lecture's list of things "Docker Compose Cannot" do, explain why this same update-and-rollback would be much harder to do safely with Docker Compose alone.**
Docker Compose handles single-host container management and requires manually stopping/restarting containers during updates, causing downtime unless complex proxy configurations exist. Kubernetes Deployment manages automated zero-downtime rolling updates natively. It replaces old pods with new ones incrementally, monitors health probes, and supports one-command automated rollbacks if an error occurs.

**Checkpoint Q7. Explain why the frontend and API tiers use a Deployment while the database tier uses a StatefulSet. Refer to the lecture's Stateless vs Stateful comparison (pod naming, storage, ordering).**

Deployments (Frontend / API): Designed for stateless application tiers. Pods are interchangeable, receive random persistent hash suffix names, scale easily, and maintain no individual unique state or persistent local disk storage. 
StatefulSet (Database): Designed for stateful applications requiring persistence. It guarantees deterministic sticky identities, ordered operational deployment/updates, and stable association with persistent storage across restarts. 

**Checkpoint Q8. Would this data have survived if postgres had instead been deployed as a plain Deployment without a PersistentVolumeClaim? Explain your reasoning.**

No, the data would not have survived. If deployed as a plain Deployment without persistent volume claims, the database writes would exist solely within the container's temporary writable layer. Deleting the Pod would permanently purge that local container file system. The PersistentVolumeClaim ensures storage life cycles are detached from container pod lifecycles.

**Checkpoint Q9. What status did the broken pod show? Compare it against the lecture's Pod Status table (Running / Pending / CrashLoopBackOff / OOMKilled) — does it match one of these exactly, or is it a related status not explicitly listed? Explain what it means.**

Status: ImagePullBackOff
It is directly related to Pending / CrashLoopBackOff. ErrImagePull indicates that the container runtime failed to download the requested image tag from the registry. Kubernetes transitions into ImagePullBackOff, applying an exponential backoff delay before re-attempting image downloads.
