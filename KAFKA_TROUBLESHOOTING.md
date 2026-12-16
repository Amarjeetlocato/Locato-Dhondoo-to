# 📖 Kafka SASL/SCRAM Authentication, Environment Comparison & Pod Lifecycle Guide

This guide provides step-by-step instructions to compare Development (`platform-dev`) vs Production/Platform (`platform`) Kubernetes environments, diagnose Kafka SASL authentication failures (`SaslAuthenticationException`), and manage pod lifecycles.

---

## ⚔️ Environment Comparison: `platform-dev` vs `platform`

| Microservice | Development Namespace (`platform-dev`) | Production Namespace (`platform`) | Status Comparison |
| :--- | :--- | :--- | :--- |
| **billing-service** | `billing-service-dev-billing-service-*` | `billing-service-billing-service-*` | 🟢 Dev Clean / Prod Clean |
| **business-operation-service** | `business-operation-service-dev-*` | `business-operation-service-*` | 🟢 Dev Clean / Prod Clean |
| **chat-service** | `chat-service-dev-chat-service-*` | `chat-service-chat-service-*` | 🟢 Dev Active WS / Prod Active WS |
| **gateway** | `gateway-dev-gateway-*` | `gateway-gateway-*` | 🟢 Dev Routing / Prod Routing |
| **notification-service** | `notification-service-dev-*` | `notification-service-notification-service-*` | 🟢 Dev Clean / ⚠️ Prod Kafka Stopped |
| **order-service** | `order-service-dev-order-service-*` | `order-service-order-service-*` | 🟢 Dev Clean / ❌ **Prod SASL Auth Error** |
| **service-registry** | `service-registry-dev-*` | `service-registry-service-registry-*` | 🟢 Dev UP / Prod UP |
| **shop-service** | `shop-service-dev-shop-service-*` | `shop-service-shop-service-*` | 🟢 Dev Clean / ❌ **Prod SASL Auth Error** |
| **superuser-service** | `superuser-service-dev-*` | `superuser-service-superuser-service-*` | 🟢 Dev Clean / ❌ **Prod SASL Auth Error** |
| **user-service** | `user-service-dev-user-service-*` | `user-service-user-service-*` | 🟢 Dev Clean / Prod Clean |

### 📌 Key Finding from Server Log Comparison:
- **`platform-dev`**: All microservices have valid Kafka credentials mounted, with 0 authentication errors.
- **`platform`**: `order-service`, `shop-service`, and `superuser-service` hit `SaslAuthenticationException` when attempting to authenticate with `dhondoo-kafka-kafka-bootstrap.messaging.svc.cluster.local:9092` using SASL mechanism `SCRAM-SHA-512`.

---

## 🚨 Problem Summary: `SaslAuthenticationException` in `platform`

### **Symptom in Logs:**
```text
org.apache.kafka.common.errors.SaslAuthenticationException: Authentication failed during authentication due to invalid credentials with SASL mechanism SCRAM-SHA-512
Connection to node -1 (dhondoo-kafka-kafka-bootstrap.messaging.svc.cluster.local/10.43.199.193:9092) failed authentication
Fatal consumer exception; stopping container -> order-group / shop-customer-group / superuser-group stopped
```

### **Impact:**
In `platform`, Kafka consumers fail to authenticate with `dhondoo-kafka-kafka-bootstrap`, causing message listener containers to shut down and event-driven communication (order events, shop updates, notifications) to stop.

---

## 🛠️ Step-by-Step Resolution Guide on Server

### **Step 1: Compare Kafka Secrets Between `platform-dev` and `platform`**
Verify that the Kafka SASL credentials in `platform` match working credentials in `messaging` / `platform-dev`:

```bash
# Decode Kafka User Credentials in Dev vs Prod
echo "DEV Kafka User:" $(kubectl get secret dhondoo-kafka-user -n messaging -o jsonpath='{.data.user}' | base64 --decode)
echo "DEV Kafka Password:" $(kubectl get secret dhondoo-kafka-user -n messaging -o jsonpath='{.data.password}' | base64 --decode)

echo "PROD Kafka User:" $(kubectl get secret dhondoo-kafka-user -n platform -o jsonpath='{.data.user}' | base64 --decode 2>/dev/null || echo "Secret not found in platform")
```

### **Step 2: Sync Working Kafka Secret from `messaging` / `platform-dev` to `platform`**
If the Kafka secret is missing or mismatched in `platform`:

```bash
kubectl get secret dhondoo-kafka-user -n messaging -o yaml | \
  sed 's/namespace: messaging/namespace: platform/' | \
  kubectl apply -f -
```

---

### **Step 3: Verify Microservice Environment Variables**
Inspect what environment variables the pod is actually using in `platform`:

```bash
# Check Order Service environment variables in platform namespace
kubectl exec -it -n platform $(kubectl get pods -n platform -l app=order-service -o jsonpath='{.items[0].metadata.name}') -- env | grep -i KAFKA
```

---

### **Step 4: Correct Spring Boot `application.yml` / `application.properties` JAAS Config**
Ensure Spring Boot Kafka configuration uses the exact required SASL SCRAM-SHA-512 format:

```yaml
spring:
  kafka:
    bootstrap-servers: dhondoo-kafka-kafka-bootstrap.messaging.svc.cluster.local:9092
    properties:
      security.protocol: SASL_PLAINTEXT # or SASL_SSL if TLS is enabled
      sasl.mechanism: SCRAM-SHA-512
      sasl.jaas.config: org.apache.kafka.common.security.scram.ScramLoginModule required username="${KAFKA_USER}" password="${KAFKA_PASSWORD}";
```

> ⚠️ **Note:** Pay attention to trailing semicolons `;` and proper quotation marks `username="..." password="..."` in `sasl.jaas.config`.

---

### **Step 5: Sync Credentials & Restart Affected Deployments**
After syncing secrets or updating properties, restart pods to reload environment variables into memory:

```bash
# Restart all affected microservice deployments in platform
kubectl rollout restart deployment order-service -n platform
kubectl rollout restart deployment shop-service -n platform
kubectl rollout restart deployment superuser-service -n platform
kubectl rollout restart deployment notification-service -n platform
kubectl rollout restart deployment billing-service -n platform
```

---

### **Step 6: Verify Live Consumer Recovery**
Run the log audit one-liner to confirm Kafka consumers reconnect cleanly without authentication errors:

```bash
for pod in $(kubectl get pods -n platform --field-selector=status.phase=Running -o jsonpath='{.items[*].metadata.name}'); do \
  echo -e "\n🔍 POD: $pod"; \
  kubectl logs -n platform $pod --tail=30 | grep -iE "kafka|sasl|scram|authenticated|stopped" || echo "✅ Clean logs"; \
done
```

---

## 🛡️ Zero-Downtime Deployment & Old Pod Safeguard

To ensure Kubernetes **NEVER deletes old working pods** if a new deployment encounters a Kafka or application startup error:

1. Configure `maxUnavailable: 0` in `Deployment` spec:
   ```yaml
   spec:
     strategy:
       type: RollingUpdate
       rollingUpdate:
         maxUnavailable: 0
         maxSurge: 1
   ```
2. Enable `readinessProbe` targeting `/actuator/health/readiness`. If Kafka connection fails, readiness check fails, and Kubernetes retains the old healthy pod while marking the new pod as `Unready`.

---

## 🧹 Old / Failed Pod Cleanup One-Liner

To safely clean up stuck or failed pods (`CrashLoopBackOff` or `Terminating`):

```bash
# Delete Failed Pods
kubectl delete pods -n platform --field-selector status.phase=Failed

# Force Remove Stuck Terminating Pods
for pod in $(kubectl get pods -n platform --no-headers | grep Terminating | awk '{print $1}'); do
  kubectl delete pod $pod -n platform --force --grace-period=0
done
```
