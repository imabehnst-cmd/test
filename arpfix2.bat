ipconfig /release
ipconfig /flushdns
ipconfig /renew

arp -d *
netsh interface ip delete arpcache

route -f

nbtstat -R
nbtstat -RR

netsh winsock reset
netsh int ip reset
netsh int ipv6 reset

netsh winhttp reset proxy

netsh advfirewall reset

net stop dnscache
net start dnscache

net stop dhcp
net start dhcp
