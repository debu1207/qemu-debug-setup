# Embedded Linux Filesystem Lab & Debug Environment

A minimalist, high-performance Embedded Linux development and debugging environment designed to analyze, benchmark, and understand filesystem driver internals. This project provides automated workflows for generating a highly optimized root filesystem (`rootfs`), custom filesystem creation utilities, and a non-KVM software-accelerated QEMU execution engine configured for safe, deterministic kernel debugging.

This laboratory environment is designed to bypass virtualization constraints (such as missing host KVM kernel modules) by utilizing optimized software-emulated CPU states, allowing deep inspection of filesystem structures, asynchronous I/O performance via `io_uring`, and baseline performance profiling using `fio`.

---

## 🛠 Project Architecture

The repository is structured to separate rootfs staging, structural image creation, and target runtime execution:

```text
├── rootfs/                  # Staging directory for the target root filesystem
│   ├── bin/                 # Core binaries (BusyBox, natively compiled fio, etc.)
│   ├── etc/                 # Initialization scripts (init, fstab, sysctl.conf)
│   ├── proc/, sys/, dev/    # Kernel interface mount targets
│   └── mnt/                 # Mount points for custom filesystem testing
├── utils/                   # Filesystem creation and structural layout tools
│   ├── mkfs.custom          # Automated image generation script
│   └── packing_helpers/     # Serialization adjustments for target filesystems
├── qemurun.sh               # Headless QEMU execution engine script
└── README.md                # Environment documentation
