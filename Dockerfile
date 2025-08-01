
FROM node:18-alpine AS build

WORKDIR /app

COPY package*.json ./
RUN npm install


COPY . .


RUN npm run build

# Stage 2: Serve app with nginx
FROM nginx:1.25-alpine

# Copy build output to nginx html folder
COPY --from=build /app/build /usr/share/nginx/html

# Expose nginx port
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
