# Monitoring Network Connections

Running service in TCP port

```bash
netstat -nltp
```

List available ports to connect

```bash
nmap example.com
```

Check if a specific port is open to connect

```bash
telnet example.com 22
```

Network connected IP address

```bash
netstat -ntu|awk '{print $5}'|cut -d: -f1 -s|sort|uniq -c|sort -nk1 -r
```

Alive connection in HTTP service

```bash
netstat -ant | grep -E ":80|:443" | wc -l
```

```bash
ss -ant | grep -E ":80|:443" | wc -l
```
