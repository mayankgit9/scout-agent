FROM mcr.microsoft.com/playwright:v1.53.0-noble
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
COPY server.js index.html ./
CMD ["node","server.js"]
