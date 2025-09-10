#!/bin/bash

echo "Testing insecure manifests (should be blocked):"

echo "1. Testing privileged pod:"
kubectl apply -f insecure-manifests/01-privileged-pod.yaml

echo "2. Testing hostPath pod:"
kubectl apply -f insecure-manifests/02-hostpath-pod.yaml

echo "3. Testing root user pod:"
kubectl apply -f insecure-manifests/03-root-user-pod.yaml

echo "Testing secure manifests (should be accepted):"

echo "4. Testing secure pod:"
kubectl apply -f secure-manifests/01-secure.yaml

echo "5. Testing secure volume pod:"
kubectl apply -f secure-manifests/02-secure.yaml

echo "6. Testing secure user pod:"
kubectl apply -f secure-manifests/03-secure.yaml

echo "Verification completed."