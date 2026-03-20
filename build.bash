#!/bin/bash

docker="$(which sudo) docker" # if sudo exists, it doesn't hurt, even if we're already root.
image_name="chtis/yt-dlp"

# update the base image
parent_image_name=$(grep '^FROM' Dockerfile | cut -b6-)
$docker pull $parent_image_name

$docker build -t $image_name:latest . || exit 1
mkdir -p dummy
version=$($docker run --rm -v $PWD/dummy:/data:ro $image_name:latest --version)
rmdir dummy
if [ -z "$version" ]; then
	echo "error: cannot determine version number of new image $image_name"
	exit 1
fi

$docker tag $image_name:latest $image_name:$version

$docker login || exit 1
$docker push $image_name:$version
$docker push $image_name:latest

