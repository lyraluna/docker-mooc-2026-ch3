#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

# Download repo from github
git clone https://github.com/$1.git

# Build dockerfile located in root
buildDir=$(echo $1 | cut -d "/" -f 2)
docker build -t $2 $buildDir

# Publish to docker hub
docker push $2