FROM registry.community.greenbone.net/community/nginx:latest

# Copy your branding assets directly into the built-in Nginx layer
COPY ./branding/config.js /usr/share/nginx/html/gsa/config.js
COPY ./branding/logo_login.png /usr/share/nginx/html/gsa/img/logo_login.png

# Inject your script hook cleanly right below the page opening header tag
RUN sed -i 's|<head>|<head><script src="/gsa/config.js"></script>|g' /usr/share/nginx/html/gsa/index.html
