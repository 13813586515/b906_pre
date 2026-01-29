# Use a Java base image for development
FROM eclipse-temurin:17-jdk

# Install build tools and utilities
RUN apt-get update && apt-get install -y \
    curl \
    git \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Set the working directory
WORKDIR /workspace

# Copy the project files
COPY . /workspace/

# Default to bash shell for development
CMD ["/bin/bash"]