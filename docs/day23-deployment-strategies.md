\# Day 23 - Kubernetes Deployment Strategies



\## Objective



Implement and understand Kubernetes deployment strategies

for reliable and zero-downtime application deployments.



\## 1. Rolling Update



Configured Kubernetes Deployment with:



\- Strategy: RollingUpdate

\- maxSurge: 1

\- maxUnavailable: 0



This allows gradual replacement of application pods.



\## 2. Zero-Downtime Deployment



Performed a deployment restart and monitored:



\- Pod creation

\- Pod termination

\- Readiness probes

\- ReplicaSet changes

\- Deployment rollout status



\## 3. Recreate Strategy



Implemented and tested the Recreate strategy.



Old pods are terminated before new pods are created.



\## 4. Blue-Green Deployment



Studied parallel Blue and Green environments.



Implemented traffic switching through Kubernetes Service selectors.



\## 5. Canary Deployment



Studied gradual application rollout using stable and canary deployments.



Explored Service-based traffic distribution.



\## 6. Rollback



Practiced:



kubectl rollout history

kubectl rollout undo

kubectl rollout status



\## 7. Application Health



Verified Spring Boot Actuator health endpoint.



Verified Prometheus metrics endpoint.



\## Outcome



Improved understanding of Kubernetes deployment

strategies, rollout management, rollback and

production deployment reliability.

