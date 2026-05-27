#!/bin/sh

cp ./busybox ./rootfs/bin/busybox
chmod +x rootfs/bin/busybox

# Symlink basic setup tools
ln -s busybox rootfs/bin/sh
ln -s busybox rootfs/bin/mount
ln -s busybox rootfs/bin/grep
ln -s busybox rootfs/bin/ls
ln -s busybox rootfs/bin/cat
ln -s busybox rootfs/bin/chmod
ln -s busybox rootfs/bin/ps


