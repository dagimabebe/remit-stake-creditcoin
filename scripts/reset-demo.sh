#!/bin/bash
docker-compose down -v
docker-compose up -d postgres redis
sleep 5
yarn prisma migrate
yarn demo:seed
echo "Demo environment reset."
