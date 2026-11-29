#!/bin/bash

nmcli connection modify "Wired connection 1" ipv4.dns  ipv4.ignore-auto-dns no ipv6.dns  ipv6.ignore-auto-dns no connection
nmcli connection up "wired connection 1"
