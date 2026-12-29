#!/bin/bash

# 1. Récupère l'IP principale de la machine Ubuntu
# hostname -I donne toutes les IP, on prend la première avec awk
export HOST_IP=$(hostname -I | awk '{print $1}')

if [ -z "$HOST_IP" ]; then
    echo "❌ Erreur : Impossible de détecter l'IP de la machine."
    exit 1
fi

echo "🚀 Détection de l'IP hôte : $HOST_IP"

# 2. Crée ou écrase le fichier .env avec la nouvelle IP
# On injecte l'IP dans le fichier .env pour que Docker Compose puisse la lire
echo "HOST_IP=$HOST_IP" > .env
echo "ODOO_URL=http://$HOST_IP:8069/" >> .env
echo "PGADMIN_URL=http://$HOST_IP:80/" >> .env
echo "WEBAPP_URL=http://$HOST_IP:8080/" >> .env

echo "✅ Fichier .env mis à jour."

# 3. Lance Docker Compose
docker compose up -d

