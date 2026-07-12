FROM registry.community.greenbone.net/community/nginx:latest

# Use JSON Array formatting to safely handle spaces in folder paths
COPY ["./company logos/logo_login.png", "/usr/share/nginx/html/gsa/img/logo_login.png"]
COPY ["./branding/config.js", "/usr/share/nginx/html/gsa/config.js"]

# Cleanly inject your script tag into the index template file
RUN sed -i 's|<head>|<head><script src="/gsa/config.js"></script>|g' /usr/share/nginx/html/gsa/index.html
