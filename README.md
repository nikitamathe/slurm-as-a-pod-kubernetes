# Project Title
Slurm-as-a-Pod: Deploying Self-Contained HPC Clusters on Kubernetes

## Project Description
This project demonstrates how to deploy High-Performance Computing (HPC) clusters using Slurm inside Kubernetes pods. Each pod acts as a self-contained mini HPC cluster, enabling scalable, flexible, and efficient workload management.

The system integrates Kubernetes orchestration with Slurm scheduling to support parallel jobs, job arrays, autoscaling, and monitoring.

## Objectives
- Deploy Slurm inside Kubernetes pods  
- Enable isolated HPC clusters  
- Support parallel and batch processing  
- Implement resource quotas  
- Provide monitoring dashboard  
- Ensure scalability and security

## Technologies Used
- Kubernetes (v1.29)
- Slurm Workload Manager
- Docker
- Ubuntu Server 22.04
- MPI / OpenMP
- VirtualBox
- containerd
- Calico CNI

## System Architecture
- Master Node (Controller + Scheduler)
- Worker Nodes (Job Execution)
- Persistent Storage (NFS/PVC)
- Kubernetes Dashboard
- Autoscaler (HPA)

## Features
✔ Parallel Processing (MPI & OpenMP)  
✔ Job Arrays  
✔ Resource Quota Management  
✔ Kubernetes Dashboard  
✔ Security Scanning (Popeye)  
✔ Auto Scaling (HPA)  

##  Project Structure

project-root/
│
├── docker/
│ └── Dockerfile
├── k8s/
│ ├── slurm-controller.yaml
│ ├── slurm-worker.yaml
│ ├── configmap.yaml
│ └── quota.yaml
├── scripts/
│ └── submit.sh
├── docs/
│ └── report.pdf
└── README.mdproject-root/
│
├── docker/
│ └── Dockerfile
├── k8s/
│ ├── slurm-controller.yaml
│ ├── slurm-worker.yaml
│ ├── configmap.yaml
│ └── quota.yaml
├── scripts/
│ └── submit.sh
├── docs/
│ └── report.pdf
└── README.md

## Installation & Setup

### 1) Clone the Repository
bash
git clone https://github.com/your-username/your-repo-name.git
cd your-repo-name

### 2) Setup Kubernetes Cluster
sudo kubeadm init
kubectl apply -f calico.yaml

### 3) Build Docker Image
docker build -t yourname/slurm-hpc .
docker push yourname/slurm-hpc

### 4) Deploy Slurm
kubectl apply -f k8s/

## How to Run Jobs
### 1) Submit a Job
sbatch submit.sh

### 2) Check Status
squeue

### 3) View Nodes
sinfo


## Results
Successful Slurm deployment
Efficient parallel execution
Stable resource management
Real-time monitoring
Improved scalability

## 



