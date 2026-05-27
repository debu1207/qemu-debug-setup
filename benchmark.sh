#!/bin/sh

./fio --name=randread_test \
	--filename=./rootfs/data/lib/libz3.so.4 \
	--rw=randread \
	--bs=4k \
	--loops=1 \
	| grep "read:"

