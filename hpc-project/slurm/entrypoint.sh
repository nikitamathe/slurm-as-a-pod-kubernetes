#!/bin/bash
set -e

# Start Munge (Authentication Service)
service munge start

# Check role (passed via Kubernetes Env Variable)
if [ "$1" = "slurmctld" ]; then
    echo "Starting Slurm Controller (Master)..."
    exec slurmctld -D
elif [ "$1" = "slurmd" ]; then
    echo "Starting Slurm Daemon (Worker)..."
    exec slurmd -D
else
    echo "Unknown Role! Running Bash..."
    exec /bin/bash
fi




