## Команды для настройки

`minikube start --driver=docker --cni=calico`

`kubectl create namespace client`

`kubectl run front-end-app --image=nginx --labels role=front-end --namespace=client --expose --port 80`

`kubectl run back-end-api-app --image=nginx --labels role=back-end-api --namespace=client --expose --port 80`

`kubectl run admin-front-end-app --image=nginx --labels role=admin-front-end --namespace=client --expose --port 80`

`kubectl run admin-back-end-api-app --image=nginx --labels role=admin-back-end-api --namespace=client --expose --port 80`

`kubectl apply -f .\default-deny.yaml -n client`

`kubectl apply -f .\dns-allow.yaml -n client`

`kubectl apply -f .\admin-api-allow.yaml -n client`

`kubectl apply -f .\non-admin-api-allow.yaml -n client`


## Команды для проверки

1. ***front-end -> back-end-api***

`kubectl run test-frontend --rm -i --image=alpine -n client --labels=role=front-end --restart=Never -- wget -qO- --timeout=2 http://back-end-api-app`

***Результат:***
<code>
<div>
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
body { width: 35em; margin: 0 auto;
font-family: Tahoma, Verdana, Arial, sans-serif; }
</style>
</head>
<body>
<h1>Welcome to nginx!</h1>
<p>If you see this page, the nginx web server is successfully installed and
working. Further configuration is required.</p>

<p>For online documentation and support please refer to
<a href="http://nginx.org/">nginx.org</a>.<br/>
Commercial support is available at
<a href="http://nginx.com/">nginx.com</a>.</p>

<p><em>Thank you for using nginx.</em></p>
</body>
</html>
pod "test-frontend" deleted
</div>
</code>

2. ***front-end -> admin-back-end-api***

`kubectl run test-frontend-admin --rm -i --image=alpine -n client --labels=role=front-end --restart=Never -- wget -qO- --timeout=2 http://admin-back-end-api-app`

***Результат:***
<code>
If you don't see a command prompt, try pressing enter.
wget: download timed out
pod "test-frontend-admin" deleted
pod client/test-frontend-admin terminated (Error)
</code>

3. ***admin-front-end -> admin-back-end-api***

`kubectl run test-admin --rm -i --image=alpine -n client --labels=role=admin-front-end --restart=Never -- wget -qO- --timeout=2 http://admin-back-end-api-app.client.svc.cluster.local`

***Результат:***
<code>
<div>
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
html { color-scheme: light dark; }
body { width: 35em; margin: 0 auto;
font-family: Tahoma, Verdana, Arial, sans-serif; }
</style>
</head>
<body>
<h1>Welcome to nginx!</h1>
<p>If you see this page, the nginx web server is successfully installed and
working. Further configuration is required.</p>

<p>For online documentation and support please refer to
<a href="http://nginx.org/">nginx.org</a>.<br/>
Commercial support is available at
<a href="http://nginx.com/">nginx.com</a>.</p>

<p><em>Thank you for using nginx.</em></p>
</body>
</html>
pod "test-admin" deleted
</div>
</code>

4. #### admin-front-end -> back-end-api

`kubectl run test-admin-frontend --rm -i --image=alpine -n client --labels=role=admin-front-end --restart=Never -- wget -qO- --timeout=2 http://back-end-api-app.client.svc.cluster.local`

***Результат:***

<code>
If you don't see a command prompt, try pressing enter.
wget: download timed out
pod "test-admin-frontend" deleted
pod client/test-admin-frontend terminated (Error)
</code>
