# --- build stage ---
FROM node:20-alpine AS build
WORKDIR /src
COPY package.json ./
RUN npm install --omit=dev
COPY app.js ./

# --- runtime ---
FROM node:20-alpine
WORKDIR /app
COPY --from=build /src /app
ENV PORT=8080
EXPOSE 8080
CMD ["npm", "start"]