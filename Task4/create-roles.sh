#!/bin/bash

kubectl create namespace client


# Cluster-edit
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-edit
rules:
- apiGroups: ["*"]
  resources: ["pods", "services", "deployments", "configmaps", "nodes", "namespaces"]
  verbs: ["get", "list", "watch", "create", "update", "delete", "patch"]
EOF

# Cluster-view
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-view
rules:
- apiGroups: ["*"]
  resources: ["pods", "services", "deployments", "configmaps", "nodes", "namespaces"]
  verbs: ["get", "list", "watch"]
EOF

# Client-secret
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  namespace: client
  name: client-secret
rules:
- apiGroups: [""]
  resources: ["secrets"]
  verbs: ["get", "list", "watch", "create", "update", "delete", "patch"]
EOF

# Client-edit
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  namespace: client
  name: client-edit
rules:
- apiGroups: ["*"]
  resources: ["pods", "services", "deployments", "configmaps"]
  verbs: ["get", "list", "watch", "create", "update", "delete", "patch"]
EOF
