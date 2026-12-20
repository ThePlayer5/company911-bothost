
FROM node:20-alpine

WORKDIR /app

ENV NODE_ENV=production
ENV DATA_DIR=/app/data

RUN mkdir -p /app/data && chmod 777 /app/data

COPY index.js package.json knowledge.txt ./

EXPOSE 3000

CMD ["node", "index.js"]
