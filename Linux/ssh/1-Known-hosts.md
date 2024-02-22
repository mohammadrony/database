# SSH known hosts

Add host as known hosts

```bash
ssh-keyscan -H <host-address> >> ~/.ssh/known_hosts
```

Remove host from known hosts

```bash
ssh-keygen -R <host-address>
```
