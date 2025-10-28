#!/bin/sh
#
# 发送通知
notify-send "正在启动DHCP" "DHCP加载中..." -t 8000 -i application-x-executable &

# 改变鼠标光标为等待状态
hyprctl setcursor wait 1

systemctl start dhcpcd@wlan0
/home/bombless/v2rayN-linux-64/v2rayN
#hyprctl dispatch movetoworkspacesilent 5


while ! hyprctl clients | grep 'class: v2rayN'; do
    sleep 0.2
done

#hyprctl dispatch movetoworkspacesilent 5
hyprctl dispatch movetoworkspacesilent 5,class:v2rayN

