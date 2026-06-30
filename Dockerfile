FROM mirror.gcr.io/library/nginx:alpine
COPY space_invaders.html /usr/share/nginx/html/index.html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]