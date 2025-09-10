#!/bin/bash

# Привязка cluster-edit роли к Arthur (devops)
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: cluster-edit-binding
subjects:
- kind: User
  name: arthur
  apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: cluster-edit
  apiGroup: rbac.authorization.k8s.io
EOF

# Привязка cluster-view роли к Emma (secops)
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: cluster-view-binding-emma
subjects:
- kind: User
  name: emma
  apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: cluster-view
  apiGroup: rbac.authorization.k8s.io
EOF

# Привязка client-secret роли к Amelia (manager-client)
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: client-secret-binding
  namespace: client
subjects:
- kind: User
  name: amelia
  apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: client-secret
  apiGroup: rbac.authorization.k8s.io
EOF

# Привязка client-edit роли к John (dev-client)
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: client-edit-binding
  namespace: client
subjects:
- kind: User
  name: john
  apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: client-edit
  apiGroup: rbac.authorization.k8s.io
EOF
