# 📖 Kafka SASL/SCRAM Authentication, ACL Authorization & GitOps Guide

This guide details how to diagnose, test, and resolve Kafka SASL authentication failures (`SaslAuthenticationException`) and Kafka ACL authorization failures (`TopicAuthorizationException`) across microservices in the Kubernetes cluster.

---

## 🚨 Problem Analysis from Pod Logs

### 1. **SASL Authentication vs ACL Authorization Errors:**

| Log Error | Root Cause | Impact |
| :--- | :--- | :--- |
| `SaslAuthenticationException` | Invalid username/password or SCRAM-SHA-512 secret mismatch | Handshake fails; connection rejected |
| `TopicAuthorizationException: Not authorized to access topics: [product-events]` | Kafka ACLs restrict the user from reading/writing to specific topics or consumer groups | SASL authentication succeeds, but consumer is rejected from partition & stops |

### 2. **Affected Services in `platform`:**
- **`order-service`**: `TopicAuthorizationException: Not authorized to access topics: [product-events]` (Consumer group: `order-group`)
- **`shop-service`**: `TopicAuthorizationException: Not authorized to access topics: [customer-events]` (Consumer group: `shop-customer-group`)
- **`superuser-service`**: `TopicAuthorizationException: Not authorized to access topics: [billing-events]` (Consumer group: `superuser-group`)

---

## 🛠️ Step 1: Fix Kafka Topic & Consumer Group ACL Authorizations

Run this command on your server to grant full `Read`, `Write`, and `Describe` ACL permissions for all topics and consumer groups to `dhondoo-kafka-user`:

```bash
# Grant Wildcard READ, WRITE, DESCRIBE ACLs for all topics and consumer groups
kubectl exec -it -n messaging dhondoo-kafka-dhondoo-kafka-pool-0 -c kafka -- \
  /opt/kafka/bin/kafka-acls.sh \
  --bootstrap-server localhost:9092 \
  --add \
  --allow-principal User:dhondoo-kafka-user \
  --operation Read --operation Write --operation Describe \
  --topic '*' --group '*'
```

---

## 📄 Step 2: Strimzi GitOps `KafkaUser` Manifest Fix

If your cluster uses Strimzi Operator GitOps declarations, update your `KafkaUser` custom resource to allow wildcard topic & group operations:

```yaml
apiVersion: kafka.strimzi.io/v1beta2
kind: KafkaUser
metadata:
  name: dhondoo-kafka-user
  namespace: messaging
spec:
  authentication:
    type: scram-sha-512
  authorization:
    type: simple
    acls:
      # Allow Read/Write/Describe on ALL Topics
      - resource:
          type: topic
          name: "*"
          patternType: literal
        operation: Read
      - resource:
          type: topic
          name: "*"
          patternType: literal
        operation: Write
      - resource:
          type: topic
          name: "*"
          patternType: literal
        operation: Describe
      # Allow Read/Describe on ALL Consumer Groups
      - resource:
          type: group
          name: "*"
          patternType: literal
        operation: Read
      - resource:
          type: group
          name: "*"
          patternType: literal
        operation: Describe
```

---

## 🧪 Step 3: Run Automated Kafka Health & ACL Verification Test

Execute this script on your root server to test Kafka SASL authentication, ACL authorization, pub/sub topic operations, and scan microservice pod logs for zero errors:

```bash
#!/bin/bash
echo "=========================================================="
echo "🧪 Running Automated Kafka SASL & ACL Health Verification"
echo "=========================================================="

# 1. Test SASL SCRAM-SHA-512 Handshake & Topic Access
echo -e "\n1. Checking Kafka Topics List via SASL SCRAM..."
kubectl exec -it -n messaging dhondoo-kafka-dhondoo-kafka-pool-0 -c kafka -- \
  /opt/kafka/bin/kafka-topics.sh \
  --bootstrap-server dhondoo-kafka-kafka-bootstrap.messaging.svc.cluster.local:9092 \
  --list || echo "❌ Topic list failed"

# 2. Restart Pods to Re-trigger Consumer Handshake
echo -e "\n2. Restarting Microservice Pods in 'platform'..."
kubectl rollout restart deployment order-service shop-service superuser-service notification-service billing-service -n platform

# 3. Wait for Rollout Completion
echo -e "\n3. Waiting for rollout completion..."
kubectl rollout status deployment order-service -n platform --timeout=60s

# 4. Scan Pod Logs for Kafka Authentication / Authorization Errors
echo -e "\n4. Auditing Pod Logs for Kafka Errors..."
for pod in $(kubectl get pods -n platform --field-selector=status.phase=Running -o jsonpath='{.items[*].metadata.name}'); do
  echo -e "\n🔍 POD: $pod"
  ERRORS=$(kubectl logs -n platform $pod --tail=50 | grep -iE "SaslAuthenticationException|TopicAuthorizationException|Fatal consumer exception")
  if [ -n "$ERRORS" ]; then
    echo "❌ KAFKA ERROR FOUND in $pod:"
    echo "$ERRORS"
  else
    echo "✅ Clean (0 Kafka Auth/ACL Errors)"
  fi
done
```

---

## 🛡️ Zero-Downtime Rolling Update & Probe Protection

Ensure that if Kafka authentication fails on a newly deployed pod, Kubernetes **does NOT kill old healthy pods**:

```yaml
spec:
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxUnavailable: 0
      maxSurge: 1
```

If Kafka fails, `readinessProbe` fails, keeping traffic routed 100% to old running pods while keeping the deployment stable.
