set -e

NAME="kubernetes-demo-api"
USERNAME="jeezlouis"
IMAGE="$USERNAME/$NAME:latest"

echo "Building docker image..."
docker build -t $IMAGE .

echo "Pushing image to docker hub..."
docker push $IMAGE

echo "Applying kubernetes manifest"
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods ..."
kubectl get pods

echo "Getting services..."
kubectl get services

echo "Fetching the main service"
kubectl get services $NAME-service

