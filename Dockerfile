# 1. Építési fázis (Angular lefordítása)
FROM node:20 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build -- --configuration production

# 2. Futtatási fázis (Nginx webszerver)
FROM nginx:alpine
COPY --from=build /app/dist/task-app/browser /usr/share/nginx/html
# Ha az Angularod máshova generál, azt majd itt javítjuk, de ez a standard 17-es verziónál
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]