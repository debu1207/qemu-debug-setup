#!/bin/sh

echo 3 > /proc/sys/vm/drop_caches

sleep 2

fio --name=randread_test \
	--filename=./lib/libz3.so.4 \
	--rw=randread \
	--bs=4k \
	--loops=1 \
	| grep "read:"

