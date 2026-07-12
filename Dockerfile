FROM registry.community.greenbone.net/community/nginx:latest

# Copy your custom company logos directly into the default GSA web layout folders
COPY ./company\ logos/logo_login.png /usr/share/nginx/html/gsa/img/logo_login.png
COPY ./branding/config.js /usr/share/nginx/html/gsa/config.js

# Inject your script title hook right under the page opening header block
RUN sed -i 's|<head>|<head><script src="/gsa/config.js"></script>|g' /usr/share/nginx/html/gsa/index.html
