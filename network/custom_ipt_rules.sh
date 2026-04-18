#!/bin/bash
# Universal baseline iptables rules for all machines.
# All incoming traffic is NATed to a single IP, so filtering is port-based only.
# Do NOT add subnet/IP blocks here — risks blocking the checker server.

# Flush existing rules
iptables -F
iptables -X

# Default policies — ACCEPT on INPUT to avoid accidentally killing checker ticks
iptables -P INPUT ACCEPT
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# Allow loopback
iptables -A INPUT -i lo -j ACCEPT

# Drop invalid packets early
iptables -A INPUT -m state --state INVALID -j DROP

# Allow established and related connections
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

# Allow ICMP (ping checks by checker)
iptables -A INPUT -p icmp -j ACCEPT

# Allow SSH (needed for team admin and blackteam access)
iptables -A INPUT -p tcp --dport 22 -j ACCEPT

# Save rules so they persist across reboots
iptables-save > /etc/iptables/rules.v4