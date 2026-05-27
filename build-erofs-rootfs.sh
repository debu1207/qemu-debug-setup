#!/bin/sh

if [ $# -eq 2 ]; then
	MAX_EXTENT="$1"
	CLUSTER="$2"
else
	MAX_EXTENT=131072
	CLUSTER=65536
fi

if [ -e "./rootfs.erofs" ]; then
	echo "rootfs.erofs already exists"
	echo "Clean build"
	rm -f ./rootfs.erofs
fi

./mkfs.erofs -zlz4hc \
	-C${CLUSTER} \
	--max-extent-bytes=${MAX_EXTENT} \
	-Efragments \
	rootfs_${CLUSTER}_${MAX_EXTENT}.erofs \
	rootfs/
