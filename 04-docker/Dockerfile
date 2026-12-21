# Static website served by Nginx (small Alpine image)
FROM nginx:1.27-alpine

# Copy the static site into Nginx's web root
# (create a site/ folder with index.html next to this Dockerfile)
COPY site/ /usr/share/nginx/html/

EXPOSE 80

# Basic healthcheck so Docker/Compose can detect a hung server
HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
