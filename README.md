# Python CI/CD Blue-Green Deployment Demo

## Overview
This project demonstrates a **CI/CD pipeline for a Python Flask application** using **Docker, Kubernetes, and Jenkins**, implementing a **Blue-Green deployment strategy** to ensure zero downtime and faster release cycles.

The pipeline automates building, pushing, and deploying the application while minimizing downtime and ensuring seamless updates.

---

## Project Architecture

root/
├── app/
│   ├── main.py
│   └── test/
│       └── test_app.py
├── kubernetes/
│   ├── deployment-blue.yaml
│   ├── deployment-green.yaml
│   ├── service.yaml
│   └── ingress.yaml
├── Dockerfile
├── Jenkinsfile
└── README.md

- `app/` → Contains the Flask application and test scripts  
- `kubernetes/` → Contains Kubernetes YAML files for deployment, service, and ingress  
- `Dockerfile` → Builds Docker image for the app  
- `Jenkinsfile` → Defines the CI/CD pipeline  
- `README.md` → Project documentation  

---

## Technologies Used
- **Python 3.10** → Flask application  
- **Docker** → Containerization  
- **Kubernetes** → Container orchestration and deployment  
- **Jenkins** → CI/CD automation  
- **Blue-Green Deployment** → Zero-downtime release strategy  
- **GitHub** → Source code management  

---

## Features
- Automated Docker image build and push to DockerHub  
- Blue-Green deployment using Kubernetes  
- CI/CD pipeline using Jenkins  
- Zero downtime deployments  
- Easy to replicate and extend  

---

## Prerequisites
- Docker installed on your machine  
- Kubernetes cluster (Minikube or cloud)  
- Jenkins installed (local or server)  
- Git and GitHub account  

---

## Local Setup

1. **Clone the repository:**

```bash
git clone https://github.com/KathakaliSaha/bluegreen-cicd-demo.git
cd bluegreen-cicd-demo

2.	Build Docker image locally:
docker build -t kathakali1607/test-image:1 -f Dockerfile .

3.	Run Docker container locally:
docker run -p 5000:5000 kathakali1607/test-image:1

Open a browser → http://localhost:5000 to verify the app is running

4.	Push Docker image to DockerHub:
docker push kathakali1607/test-image:1

Kubernetes Deployment :
kubectl apply -f kubernetes/deployment-blue.yaml
kubectl apply -f kubernetes/deployment-green.yaml
kubectl apply -f kubernetes/service.yaml
kubectl apply -f kubernetes/ingress.yaml   # optional

•	Check running pods:
kubectl get pods

•	Check services:
kubectl get svc

Jenkins CI/CD Pipeline
	1.	Create a Jenkins job pointing to this GitHub repository
	2.	Use the provided Jenkinsfile in the repo
	3.	Run the pipeline; it will automatically:
	•	Build the Docker image
	•	Push it to DockerHub
	•	Deploy to Kubernetes using Blue-Green deployment


Author

Kathakali Saha



