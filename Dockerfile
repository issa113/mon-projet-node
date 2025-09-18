# Étape 1 : utiliser l'image officielle Node.js
FROM node:20-alpine

# Définir le répertoire de travail dans le conteneur
WORKDIR /app

# Copier package.json et package-lock.json
COPY package*.json ./

# Installer les dépendances
RUN npm install

# Copier le reste du projet
COPY . .

# Exposer le port sur lequel l'app va tourner
EXPOSE 3000

# Commande pour démarrer l'application
CMD ["node", "index.js"]
