# Use Nginx as the web server
FROM nginx:alpine

# Copy your HTML file to Nginx's web directory
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]

