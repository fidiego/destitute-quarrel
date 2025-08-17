#!/bin/bash

set -e
set -o pipefail
set -u

# Get the git commit hash for tagging
tag=`git rev-parse HEAD`

# Get all directories in the containers folder
directories=`ls ./containers`

echo "Building Docker images for containers..."
echo "Using tag: $tag"

# Iterate through each container directory
for dir in $directories; do
    container_path="./containers/$dir"
    container_name="$dir"

    # Check if directory exists and contains a Dockerfile
    if [ -d "$container_path" ] && [ -f "$container_path/Dockerfile" ]; then
        echo "Building container: $dir"

        # Build the Docker image with the container name and git hash tag
        # TODO: add tag for full repository
        docker build  -t "$dir:$tag" -t "$dir:latest" --file "$container_path/Dockerfile" "$container_path"

        echo "Successfully built $dir:$tag and $dir:latest"
    else
        echo "Skipping $dir: No Dockerfile found"
    fi
done

echo "Build process completed!"
