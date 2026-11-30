ARG NODE_VERSION=24
FROM node:${NODE_VERSION}-alpine
LABEL 	org.opencontainers.image.authors="SuperFlyXXI <superflyxxi@yahoo.com>" \
	org.opencontainers.image.source="https://github.com/superflyxxi/phone-compare" \
	org.opencontainers.image.base.name="node:${NODE_VERSION}-alpine"
EXPOSE 3000
ENV 	NODE_ENV=production \
	DATA_DIR=/data
RUN mkdir ${DATA_DIR}
WORKDIR /app
ENTRYPOINT ["npm"]
CMD ["start"]
ADD package* /app/
RUN npm ci --omit=dev
ADD src /app/src
