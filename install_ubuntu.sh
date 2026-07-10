#!/usr/bin/env bash

sudo apt-get update
sudo apt-get -qq install python3 python3-pip gcc git libncurses5-dev -y
pip install scons requests tqdm kconfiglib pyyaml

# 从个人镜像仓库的 env_gd_ci 分支拉取 touch_env.sh（而不是官方 master），
# 保证 install_ubuntu.sh 和 touch_env.sh 引用的是同一个锁定版本。
url=https://raw.githubusercontent.com/jianpingwu1/rtt_env_mirror/env_gd_ci/touch_env.sh
if [ $1 ] && [ $1 = --gitee ]; then
    url=https://gitee.com/RT-Thread-Mirror/env/raw/master/touch_env.sh
fi

wget $url -O touch_env.sh
chmod 777 touch_env.sh
./touch_env.sh $@
rm touch_env.sh
