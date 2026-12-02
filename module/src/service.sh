#!/system/bin/sh

set -e

MODDIR=${0%/*}

cd "$MODDIR"

# INFO: Utilize the one with the biggest output, as some devices with Tango have the full list
#         in ro.product.cpu.abilist but others only have a subset there, and the full list in
#         ro.system.product.cpu.abilist
CPU_ABIS_PROP1=$(resetprop ro.system.product.cpu.abilist)
CPU_ABIS_PROP2=$(resetprop ro.product.cpu.abilist)

if [ "${#CPU_ABIS_PROP2}" -gt "${#CPU_ABIS_PROP1}" ]; then
  CPU_ABIS=$CPU_ABIS_PROP2
else
  CPU_ABIS=$CPU_ABIS_PROP1
fi

if [[ "$CPU_ABIS" == *"arm64-v8a"* || "$CPU_ABIS" == *"x86_64"* ]]; then
  ./bin/zygisk-ptrace64 ctl exit
else
  # INFO: Device is 32-bit only

  ./bin/zygisk-ptrace32 ctl exit
fi

exit 0
