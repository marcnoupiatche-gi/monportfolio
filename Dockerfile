# Utilise une image légère de Nginx
FROM nginx:alpine

# Copie tous les fichiers du site dans le dossier de Nginx
COPY . /usr/share/nginx/html

# Expose le port 80
EXPOSE 80

# Commande par défaut (déjà définie dans nginx:alpine)
# CMD ["nginx", "-g", "daemon off;"]