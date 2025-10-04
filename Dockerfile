# Dockerfile
FROM python:3.11-slim

# Install essential tools
RUN apt-get update && apt-get install -y --no-install-recommends \
    tini build-essential git curl ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# Install Python libraries
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt

# Create a non-root user and set up the workspace
RUN useradd -ms /bin/bash dev
WORKDIR /workspace
USER dev

# Set environment variables for Jupyter
ENTRYPOINT ["/usr/bin/tini","--"]
CMD ["jupyter","lab","--ip=0.0.0.0","--port=8888","--no-browser","--NotebookApp.token=${JUPYTER_TOKEN}","--NotebookApp.notebook_dir=/workspace"]

