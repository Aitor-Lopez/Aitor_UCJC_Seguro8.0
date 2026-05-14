FROM node:20-alpine
LABEL maintainer="Aitor Lopez - UCJC"
ENV NODE_ENV=production
WORKDIR /app
#Actualizacion de parches de seguridad de la distro base (Hardening real)
RUN apk update && apk upgrade && rm -rf /var/cache/apk/*
COPY src/package.json ./
RUN npm install --only=production --no-cache && rm -rf /tmp/*
COPY src/ .
EXPOSE 3000
USER node
CMD ["node", "index.js"]
