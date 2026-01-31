#!/bin/bash
set -e

echo "Installing dependencies..."
yarn install

echo "Starting infrastructure..."
docker-compose up -d postgres redis

echo "Waiting for database..."
sleep 5

echo "Running migrations..."
yarn prisma migrate

echo "Deploying contracts..."
yarn contracts deploy

echo "Seeding demo data..."
yarn demo:seed

echo "RemitStack deployed successfully."
