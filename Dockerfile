FROM nginx:alpine

# Copy the HTML file to nginx web directory
COPY regie.html /usr/share/nginx/html/index.html
COPY button-click-289742.mp3 /usr/share/nginx/html/

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]