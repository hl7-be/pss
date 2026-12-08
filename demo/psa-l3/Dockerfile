FROM node:22-slim
WORKDIR /app
COPY package.json server.mjs decision-table.csv ./
COPY public ./public
EXPOSE 4200
CMD ["node", "server.mjs"]
