# Use official Node.js image
FROM node:22-slim

# Set working directory
WORKDIR /usr/src/app

# Copy package.json if needed, or just copy server
COPY PingSystem.js ./

# Expose UDP port
EXPOSE 9000/udp

# Start server
CMD ["node", "PingSystem.js"]

