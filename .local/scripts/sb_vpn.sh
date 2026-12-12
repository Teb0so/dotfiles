#!/usr/bin/bash

VPN_NAME="skyrim-US-FL-78"

if nmcli -t -f NAME connection show --active | grep -q "^$VPN_NAME$"; then
    printf "「VPN - up」"
else
    printf "「VPN - down」"
fi
