
ARG VERSION=3.9-slim
FROM python:${VERSION}

LABEL maintainer="SylDub"

# On définit le dossier de travail
WORKDIR /opt

# On regroupe les commandes pour réduire le nombre de couches (layers)
RUN apt-get update && \
    apt-get install --no-install-recommends -y git && \
    # On clone le repo dans un sous-dossier ou directement dans /opt
    git clone https://github.com/eazytraining/projet-fils-rouge.git . && \
    # Nettoyage pour garder l'image légère
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    # Suppression des fichiers inutiles mentionnés dans ton script
    rm -r /opt/jenkins-tools /opt/releases.txt /opt/README.md /opt/*.pdf || true && \
    # Installation de flask
    pip3 install --no-cache-dir flask

# Variables d'environnement
ENV ODOO_URL='https://www.odoo.com/' 
ENV PGADMIN_URL='https://www.pgadmin.org'

# On expose le port
EXPOSE 8080

# Commande de lancement
ENTRYPOINT [ "python", "app.py" ]
