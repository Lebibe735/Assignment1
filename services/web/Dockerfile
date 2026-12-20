
# Stage 1: Build the React application.
FROM node:20-alpine AS builder

# Set the build working directory.
WORKDIR /app

# Copy dependency manifests separately for better build cache reuse.
COPY package*.json ./

# Install exactly the dependencies recorded in package-lock.json.
RUN npm ci

# Copy the application source and build the production files.
COPY . .
RUN npm run build


# Stage 2: Serve the production build using unprivileged Nginx.
FROM nginxinc/nginx-unprivileged:1.27-alpine

# Copy the Nginx configuration for the web application.
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy only the compiled React output from the build stage.
COPY --from=builder /app/dist /usr/share/nginx/html

# Document the unprivileged Nginx listening port.
EXPOSE 8080

# Run Nginx in the foreground as the container's main process.
CMD ["nginx", "-g", "daemon off;"]
