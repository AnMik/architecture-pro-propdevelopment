#!/bin/bash

echo "Validating security policies:"

echo "1. Checking Gatekeeper constraints:"
kubectl get constraints -n audit-zone

echo "2. Checking PodSecurity admission:"
kubectl get namespace audit-zone -o jsonpath='{.metadata.labels}'

echo "3. Checking running pods:"
kubectl get pods -n audit-zone -o wide

echo "4. Checking pod security contexts:"
kubectl get pods -n audit-zone -o jsonpath='{range .items[*]}{.metadata.name}{"\t"}{.spec.containers[*].securityContext}{"\n"}{end}'

echo "Validation completed."