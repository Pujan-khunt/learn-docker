# Select nodejs as the base version.
FROM node:24

# Set directory to put source code.
WORKDIR /app

# Copy only package.json and let docker build cache it.
# Hence if package.json hasn't changed, docker won't run command to install dependencies.
COPY package.json .

# Install pnpm to install dependencies
RUN npm i -g pnpm

# Install dependencies.
RUN pnpm i

# Copy everthing else into /app in container fs.
COPY . .

# Expose port on which express server is serving static files.
EXPOSE 12345

# Run the server.
CMD ["node", "src/index.js"]
