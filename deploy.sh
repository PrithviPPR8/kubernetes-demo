set -e

NAME="kubernetes-demo-api"
USERNAME="prithvippr8"
IMAGE="$USERNAME/$NAME:latest"

echo "Building docker image ..."
docker build -t $IMAGE .

echo "Pushing image to Docker Hub ..."
docker push $IMAGE

echo "Applying Kubernetes manifests ... which are basically just yaml files"
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods ..."
kubectl get pods

echo "Getting services ..."
kubectl get services

echo "Fetching the main service"
kubectl get services $NAME-service