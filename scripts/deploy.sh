set -e

HOST=$1
IMAGEM=encurtador-url
CONTAINER=encurtador-url

if [ -z "$HOST" ]; then
  echo "Informe o IP público. Ex: bash scripts/deploy.sh 1.2.3.4"
  exit 1
fi

if ! command -v docker > /dev/null; then
  sudo apt-get update
  sudo apt-get install -y docker.io
  sudo systemctl enable --now docker
fi

if command -v pm2 > /dev/null; then
  pm2 delete encurtador_url || true
  pm2 save --force || true
fi

sudo docker build -t $IMAGEM .

sudo docker rm -f $CONTAINER || true

sudo docker run -d \
  --name $CONTAINER \
  --restart always \
  -p 3000:3000 \
  -e BASE_URL=http://$HOST:3000 \
  $IMAGEM

sudo docker image prune -f

for i in 1 2 3 4 5 6 7 8 9 10; do
  if curl -fs http://localhost:3000/health > /dev/null; then
    echo "Deploy concluído! Acesse http://$HOST:3000"
    exit 0
  fi
  sleep 3
done

echo "A aplicação não respondeu. Logs do container:"
sudo docker logs $CONTAINER
exit 1
