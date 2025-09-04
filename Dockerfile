# Stage 1: Build the Nuxt.js application
FROM node:20-alpine AS build

# Set the working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json to leverage Docker layer caching
COPY package*.json ./

# Install project dependencies
RUN npm install

# Copy the rest of the application source code
COPY . .

# Build the Nuxt.js application for production
RUN npm run build

# Stage 2: Serve the Nuxt.js application
FROM node:20-alpine AS production

# Set the working directory
WORKDIR /app

# Install nuxt-start for production serving
RUN npm install -g nuxt-start

# Copy the built application from the build stage
COPY --from=build /app/.output ./server

# Expose the port Nuxt.js will listen on (default is 3000)
EXPOSE 3000

# Command to start the Nuxt.js application
CMD [ "nuxt-start", "server/index.mjs" ]