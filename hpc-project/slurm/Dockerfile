FROM ubuntu:22.04

# 1. Install Slurm and Munge
RUN apt-get update && apt-get install -y \
    slurm-wlm \
    munge \
    vim \
    python3 \
    iputils-ping \
    && rm -rf /var/lib/apt/lists/*

# 2. Create Directories
RUN mkdir -p /var/run/munge /var/log/slurm /var/lib/munge /var/spool/slurmctld /var/spool/slurmd
RUN touch /var/log/slurm/slurmctld.log /var/log/slurm/slurmd.log

# 3. Copy Config Files
COPY munge.key /etc/munge/munge.key
COPY slurm.conf /etc/slurm/slurm.conf

# 4. FIX PERMISSIONS (Ye Change kiya hai) - Munge needs ownership
RUN chmod 400 /etc/munge/munge.key
RUN chown -R munge:munge /etc/munge /var/lib/munge /var/run/munge /var/log/munge
RUN chown -R root:root /var/log/slurm /var/spool/slurmctld /var/spool/slurmd

# 5. Entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
