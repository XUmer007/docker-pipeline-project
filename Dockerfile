# Use the official lightweight nginx image
FROM nginx:alpine

# Remove default nginx static content
RUN rm -rf /usr/share/nginx/html/*

# Copy your site files into nginx's default serving directory
COPY . /usr/share/nginx/html

# Expose port 80 (nginx's default)
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

