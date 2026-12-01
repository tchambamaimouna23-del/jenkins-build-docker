FROM nginx:latest

RUN sed -i 's/nginx/mouna/g' /usr/share/nginx/html/index.html

EXPOSE 8085
