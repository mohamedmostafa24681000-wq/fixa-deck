FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
RUN sed -i 's/listen\( *\)80;/listen\1${PORT};/' /etc/nginx/conf.d/default.conf 2>/dev/null || true
ENV PORT=8080
EXPOSE 8080
CMD ["sh","-c","sed -i \"s/listen[ ]*[0-9]*;/listen ${PORT};/\" /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"]
