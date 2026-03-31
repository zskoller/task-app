# Feladatkezelő Alkalmazás (Full-Stack)
Készítette: [M80_ Koller Zsolt/OPWDH3, Le Xuan Richard /AVSTCX, Peimli Dorka /BRSAL6, Németh Árpád /WKKRW8]

Ez a projekt egy C# (.NET) alapú Backendből és egy Angular Frontendből áll. Az alkalmazás konténerizálva van (Docker), és fel van készítve Kubernetes (K8s) futtatásra is .

## 🚀 Indítás Docker Compose segítségével 
1. Nyiss egy terminált a projekt gyökerében.
2. Futtasd a következő parancsot:
   `docker compose up --build`
3. Az alkalmazás elérhető lesz a böngészőben: http://localhost:4200

## ☸️ Indítás Kubernetes segítségével 
1. Építsd fel a Docker image-eket:
   `docker build -t task-backend:latest ./backend/TaskService`
   `docker build -t task-frontend:latest ./frontend/task-app`
2. Indítsd el a klasztert:
   `kubectl apply -f ./k8s/deployment.yaml`
3. Várd meg, amíg a pod-ok elindulnak (`kubectl get pods`), majd nyisd meg: http://localhost:4200