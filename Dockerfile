FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY tau.jpg /usr/share/nginx/html/tau.jpg
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
