# k3d installation
https://github.com/PiotrSacharuk/ArgoCD/blob/master/01_configure.sh

# cluster creation
k3d cluster create kubelearning

# manual creation
kubectl run firstpod --image=nginx:latest
kubectl expose pod firstpod --type=NodePort --port=80
kubectl port-forward pod/firstpod 8080:80

kubectl create deployment mynginx --image=nginx:latest
