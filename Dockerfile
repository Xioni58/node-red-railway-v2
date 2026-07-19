FROM nodered/node-red:latest

RUN npm install \
    node-red-contrib-telegrambot \
    @flowfuse/node-red-dashboard \
    --unsafe-perm

EXPOSE 8080

CMD ["npm", "start", "--", "--userDir", "/data"]
