#!/bin/bash

set -e
set -o pipefail
set -u

# Get the git commit hash for tagging
tag=`git rev-parse HEAD`
repo="ghcr.io/fidiego/destitute-quarrel"

# Get all directories in the containers folder
directories=`ls ./containers`

echo "preparing to build and push images"
echo "using tag: $tag"

echo $CR_PAT | docker login ghcr.io -u fidiego --password-stdin

# clean up "registry" file
rm -f images.txt

echo "Building Docker images for containers..."

for dir in $directories; do
  container_path="./containers/$dir"
  container_name="$dir"
  ghcr_tag="$repo/$dir:$tag"
  echo "> ghcr.io tag: $ghcr_tag"
  echo "$dir $ghcr_tag" >> images.txt

    # Check if directory exists and contains a Dockerfile
    if [ -d "$container_path" ] && [ -f "$container_path/Dockerfile" ]; then
      echo "> building container: $dir"

      # build the docker image with the container name and git hash tag
      docker build  -t $ghcr_tag -t "$dir:$tag" -t "$dir:latest" --file "$container_path/Dockerfile" "$container_path"

      echo "successfully built $ghcr_tag and $dir:$tag and $dir:latest"

      echo "> pushing to ghcr.io"
      docker push $ghcr_tag
    else
      echo "\nskipping $dir: no dockerfile found\n"
    fi
done

echo "Build process completed!"
