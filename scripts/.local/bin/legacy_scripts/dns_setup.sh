#!/bin/bash

DNSERVER=192.168.0.66

nmcli connection modify "Wired connection 1" ipv4.ignore-auto-dns yes

nmcli connection modify "Wired connection 1" ipv4.dns $DNSERVER

nmcli connection up "Wired connection 1"
