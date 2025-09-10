#!/bin/bash

mkdir -p user-certs
cd user-certs

# Создание пользователя John (dev-client)
openssl genrsa -out john.key 2048
openssl req -new -key john.key -out john.csr -subj "//CN=john\O=dev-client"
openssl x509 -req -in john.csr -CA ~/.minikube/ca.crt -CAkey ~/.minikube/ca.key -CAcreateserial -out john.crt -days 365
kubectl config set-credentials john --client-certificate=john.crt --client-key=john.key

# Создание пользователя Amelia (manager-client)
openssl genrsa -out amelia.key 2048
openssl req -new -key amelia.key -out amelia.csr -subj "//CN=amelia\O=manager-client"
openssl x509 -req -in amelia.csr -CA ~/.minikube/ca.crt -CAkey ~/.minikube/ca.key -CAcreateserial -out amelia.crt -days 365
kubectl config set-credentials amelia --client-certificate=amelia.crt --client-key=amelia.key

# Создание пользователя Arthur (devops)
openssl genrsa -out arthur.key 2048
openssl req -new -key arthur.key -out arthur.csr -subj "//CN=arthur\O=devops"
openssl x509 -req -in arthur.csr -CA ~/.minikube/ca.crt -CAkey ~/.minikube/ca.key -CAcreateserial -out arthur.crt -days 365
kubectl config set-credentials arthur --client-certificate=arthur.crt --client-key=arthur.key

# Создание пользователя Emma (secops)
openssl genrsa -out emma.key 2048
openssl req -new -key emma.key -out emma.csr -subj "//CN=emma\O=secops"
openssl x509 -req -in emma.csr -CA ~/.minikube/ca.crt -CAkey ~/.minikube/ca.key -CAcreateserial -out emma.crt -days 365
kubectl config set-credentials emma --client-certificate=emma.crt --client-key=emma.key

# Создание контекстов для пользователей
kubectl config set-context john-context --cluster=minikube --namespace=client --user=john
kubectl config set-context amelia-context --cluster=minikube --namespace=client --user=amelia
kubectl config set-context arthur-context --cluster=minikube --user=arthur
kubectl config set-context emma-context --cluster=minikube --user=emma
