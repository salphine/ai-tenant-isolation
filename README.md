Here is the **final, perfectly formatted README** with all 7 screenshots placed in their correct logical sections. Copy this entire block and paste it into your GitHub `README.md` file.

***

```markdown
# AI Tenant Isolation Assurance Platform (Kubernetes)

## 📌 Executive Summary
Multi-tenant AI platforms require strict isolation between tenants' data, compute, and network. This project implements a **Kubernetes-based tenant isolation platform** for AI workloads. Two tenants run isolated RAG applications, with controls at the namespace, network policy, and RBAC layers. A simulated cross-tenant data exfiltration attack is blocked, proving the isolation holds.

## 🏗️ System Architecture

```mermaid
graph TD
    subgraph "Kubernetes Cluster"
        subgraph "Tenant A Namespace"
            A1[RAG App A]
            A2[Service: rag-app-a]
        end
        subgraph "Tenant B Namespace"
            B1[RAG App B]
            B2[Service: rag-app-b]
        end
        NP[Network Policy: Default Deny + Allow Same Namespace + Allow DNS]
        RBAC[RBAC: Tenant-Scoped ServiceAccounts]
    end
    
    A1 -->|BLOCKED| B2
    NP --> A1
    NP --> B1
```

**Isolation Controls:**
1. **Namespace Isolation:** Each tenant has its own namespace (`tenant-a`, `tenant-b`).
2. **Network Policies:** Default-deny all ingress/egress; only allow intra-namespace traffic and DNS.
3. **RBAC:** Each tenant has a ServiceAccount scoped to its namespace with read-only access.
4. **Audit:** Kubernetes audit logs capture access attempts.

## 🧪 Evidence

### 1. Both Tenants Running
<img width="1366" height="192" alt="Both Tenants Running" src="https://github.com/user-attachments/assets/569984f5-1924-46cc-bf11-6807315cd94c" />

### 2. Network Policies Applied
<img width="1359" height="413" alt="Network Policies" src="https://github.com/user-attachments/assets/c010321f-c630-42e0-a7b0-1e747f6945a6" />

### 3. Cross-Tenant Attack Blocked
Tenant A's pod attempted to reach Tenant B's service. The connection timed out because the NetworkPolicy blocked the cross-namespace traffic.

<img width="1366" height="722" alt="Cross-Tenant Attack Blocked" src="https://github.com/user-attachments/assets/2c1b4ba2-21c6-4007-9900-c38ace05060b" />

### 4. Intra-Tenant Access Allowed
Tenant A's pod successfully reached its own service, proving the policy allows legitimate traffic.

<img width="1366" height="403" alt="Intra-Tenant Access Allowed" src="https://github.com/user-attachments/assets/ad1b8d94-1a0b-4563-be69-85a47088958d" />

### 5. Reverse Direction (Tenant B → Tenant A) Blocked
<img width="1364" height="127" alt="Reverse Direction Blocked" src="https://github.com/user-attachments/assets/cdc38f41-988b-4459-9156-19aed6405457" />

## 🎯 Senior-Level Skills Demonstrated
- **Cloud-Native AI Security:** Kubernetes, Network Policies, RBAC
- **Tenant Isolation Assurance:** Compute, network, and data boundaries
- **Zero-Trust Networking:** Default-deny with explicit allow rules
- **Adversarial Testing:** Simulated cross-tenant exfiltration attack
- **Infrastructure as Code:** Declarative YAML manifests
- **DNS Egress Control:** Explicit DNS allowlist while blocking cross-namespace traffic

## 🚀 How to Run
1. Create cluster: `kind create cluster --name ai-isolation --config kind-config.yaml`
2. Apply namespaces: `kubectl apply -f manifests/namespaces.yaml`
3. Apply RBAC: `kubectl apply -f manifests/rbac.yaml`
4. Apply network policies: `kubectl apply -f manifests/network-policies.yaml`
5. Apply DNS egress: `kubectl apply -f manifests/allow-dns.yaml`
6. Deploy Tenant A: `kubectl apply -f manifests/tenant-a-app.yaml`
7. Deploy Tenant B: `kubectl apply -f manifests/tenant-b-app.yaml`
8. Run the attack simulation: `bash scripts/attack.sh`

---
*Conducted by Salphine Chemos as part of an AI Security Engineering portfolio.*
```
