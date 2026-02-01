# ================================
# Base image
# ================================
FROM node:18-alpine AS base
WORKDIR /app
COPY package*.json ./
RUN npm install

# ================================
# Contracts / Hardhat Stage
# ================================
FROM base AS contracts
WORKDIR /app
COPY . .
RUN npm install --save-dev hardhat
EXPOSE 8545
CMD ["npx", "hardhat", "node"]

# ================================
# Frontend Stage (Next.js)
# ================================
FROM node:18-alpine AS frontend
WORKDIR /app/frontend

# Install frontend dependencies
COPY frontend/package*.json ./
RUN npm install

# Copy frontend source
COPY frontend/ .

EXPOSE 3000
CMD ["npm", "run", "dev"]
