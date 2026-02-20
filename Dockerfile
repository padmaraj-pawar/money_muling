# Use Node.js image
FROM node:18

# Set working directory
WORKDIR /app

# Copy everything
COPY . .

# Install dependencies
RUN cd Frontend && npm install

# Build the app  
RUN cd Frontend && npm run build

# Expose port
EXPOSE 5173

# Start app
CMD ["cd", "Frontend", "npm", "run", "preview"]
