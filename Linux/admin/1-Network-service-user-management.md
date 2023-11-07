# Network Service and User Management

## All resource monitoring

```bash
ps auxf
```

```bash
htop
```

```bash
btop
```

## Network specific monitoring

```bash
netstat -nltp
```

```bash
nmap localhost
```

```bash
netstat -ntu|awk '{print $5}'|cut -d: -f1 -s|sort|uniq -c|sort -nk1 -r
```

## User management

```bash
w
```

```bash
who
```

```bash
last
```

```bash
pkill -9 -t <tty-name>
```

Thank you.
