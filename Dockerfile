
FROM node:20-alpine

WORKDIR /app

ENV NODE_ENV=production
ENV DATA_DIR=/app/data
ENV NODE_EXTRA_CA_CERTS=/app/certs/russian_trusted_root_ca_pem.crt

RUN mkdir -p /app/data && chmod 777 /app/data

COPY index.js package.json knowledge.txt ./
COPY certs/russian_trusted_root_ca_pem.crt ./certs/russian_trusted_root_ca_pem.crt

EXPOSE 3000

CMD ["node", "index.js"]
