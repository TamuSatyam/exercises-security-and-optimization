#!/bin/sh
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

git clone --depth 1 "https://github.com/$1.git" "$dir"
docker build -t "$2" "$dir"
docker push "$2"
