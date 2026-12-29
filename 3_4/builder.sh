#!/bin/sh
set -e 

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

githubRepo=$1
dockerImage=$2
buildDir=$(echo $githubRepo | cut -d "/" -f 2)

cleanup() {
	rm -rf "$buildDir"
}
# Registers the cleanup function to be called on script exit
trap cleanup EXIT

# Download repo from github
git clone https://github.com/$githubRepo

# Login to docker
docker login -u $DOCKER_USER -p $DOCKER_PWD

# Build dockerfile located in root
docker build -t $dockerImage $buildDir

# Publish to docker hub
docker push $dockerImage