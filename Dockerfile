FROM node:latest

WORKDIR /app

COPY package*.json ./

RUN npm install --f

COPY . .

RUN npm run build

RUN ls -R dist

EXPOSE 4500

CMD ["node", "dist/spoorthi-college/server/server.mjs"]
