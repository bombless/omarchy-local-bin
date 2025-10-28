#!/bin/sh
#
# 发送通知
notify-send "正在启动" "程序加载中..." -t 8000 -i application-x-executable &

# 改变鼠标光标为等待状态
hyprctl setcursor wait 1

cd /home/bombless/wav-gpt-5-high
cargo run -- ../output.wav
