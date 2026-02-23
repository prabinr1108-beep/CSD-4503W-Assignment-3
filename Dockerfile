# Use the official Nginx Alpine image as the base image
FROM nginx:alpine

# Copy the required files into the correct location inside the container
COPY index.html /usr/share/nginx/html/
COPY styles.css /usr/share/nginx/html/
COPY image.jpg /usr/share/nginx/html/

# Expose port 8085
EXPOSE 8085

# Update Nginx configuration to listen on port 8085
RUN sed -i 's/listen       80;/listen       8085;/g' /etc/nginx/conf.d/default.conf

# Start Nginx in the foreground (the default entrypoint is already set to "nginx")
CMD ["nginx", "-g", "daemon off;"]