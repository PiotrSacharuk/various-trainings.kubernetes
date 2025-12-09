# k3d installation
https://github.com/PiotrSacharuk/ArgoCD/blob/master/01_configure.sh

# cluster creation
k3d cluster create kubelearning

# manual creation
kubectl run firstpod --image=nginx:latest
kubectl expose pod firstpod --type=NodePort --port=80
kubectl port-forward pod/firstpod 8080:80

kubectl create deployment mynginx --image=nginx:latest

kubectl create secret generic nginx-secret \
  --from-literal=DATABASE_USER=your-secret-user \
  --from-literal=DATABASE_PASSWORD=your-secret-pass \
  --from-literal=API_TOKEN=your-secret-token

# debug applications
kubectl describe pod <name>
kubectl logs <name> [-c <container>] [--previous]
kubectl exec -it <name> -- /bin/bash
kubectl debug -it <name> --image=curlimages/curl --target=nginx -- sh
