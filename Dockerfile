FROM nginx:alpine

# Copia o site para o diretório do nginx
COPY . /usr/share/nginx/html

# Remove a config padrão e adiciona a nossa
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Startup: substitui PORT_PLACEHOLDER pela variável PORT do Railway (padrão 80)
CMD sh -c "sed -i \"s/PORT_PLACEHOLDER/\${PORT:-80}/g\" /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"
