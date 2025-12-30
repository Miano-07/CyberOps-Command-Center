#!/bin/bash
echo "== Network Connection Monitor =="
date
echo "Current Connections:"
netstat -tun | grep ESTABLISHED | wc-l
echo "Listening ports:"
netstat -tunl
