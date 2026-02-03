# Use an official Node.js runtime as a parent image
FROM node:18-alpine

# Set the working directory in the container
WORKDIR /app

# Copy package.json and package-lock.json (if available)
COPY ../frontend/package*.json ./

# Install dependencies
RUN npm install

# Copy the frontend application code into the container
COPY ../frontend/ .

# Build the frontend application for production
RUN npm run build

# Make port available to the world outside this container
EXPOSE 3000

# Run the frontend application when the container launches
CMD ["npm", "start"]