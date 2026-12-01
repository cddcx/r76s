#!/bin/bash

# 定位Rockchip ARMv8的内核配置文件
KERNEL_CONFIG=$(ls target/linux/rockchip/armv8/config-* | head -1)
# 写入加密引擎相关配置
echo "CONFIG_CRYPTO_DEV_ROCKCHIP=y" >> $KERNEL_CONFIG
echo "CONFIG_CRYPTO_DEV_ROCKCHIP2=y" >> $KERNEL_CONFIG
echo "CONFIG_HW_RANDOM_ROCKCHIP=y" >> $KERNEL_CONFIG
echo "# CONFIG_CRYPTO_DEV_ROCKCHIP1 is not set" >> $KERNEL_CONFIG
echo "CONFIG_CRYPTO_AES=y" >> $KERNEL_CONFIG
echo "CONFIG_CRYPTO_GCM=y" >> $KERNEL_CONFIG
