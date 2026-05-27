#!/bin/sh

ROOTFS_FILE=$1

qemu-system-x86_64 \
	-enable-kvm \
	-cpu Core2Duo \
	-m 512M	\
	-kernel bzImage \
	-drive file=${ROOTFS_FILE},format=raw,if=virtio \
	-append "root=/dev/vda init=/sbin/init rootfstype=erofs rw console=ttyS0" \
	-nographic
	#-s -S

