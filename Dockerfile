FROM registry.community.greenbone.net/community/nginx:latest

# Copy files directly into the correct Nginx container paths
COPY logo_login.png /usr/share/nginx/html/img/logo_login.png
COPY config.js /usr/share/nginx/html/config.js

# Inject your script title hook right under the opening head tag
RUN sed -i 's|<head>|<head><script src="/gsa/config.js"></script>|g' /usr/share/nginx/html/index.html
