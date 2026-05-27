#!/bin/sh

echo 0 > /sys/kernel/tracing/tracing_on

echo "" > /sys/kernel/tracing/trace

echo "function_graph" > /sys/kernel/tracing/current_tracer

echo "erofs*" > /sys/kernel/tracing/set_ftrace_filter
echo "z_erofs*" >> /sys/kernel/tracing/set_ftrace_filter

echo "$1" > /sys/kernel/tracing/set_graph_function

echo 1 > /sys/kernel/tracing/tracing_on

echo 3 > /proc/sys/vm/drop_caches

sleep 2

./workload.sh &

