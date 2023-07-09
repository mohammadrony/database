# Prepare to Login in remote machine with new user

*This documentation is prepared following the configure for AWS EC2 instance. Also, this method can be useful for other type of instance as well.*

## Login as ec2-user from a remote machine

```bash
ssh -i <secret-pem-file> ec2-user@<host-ip>
```

## Create new user

```bash
sudo useradd <user_name>
```

## Setup password for the user

Create new password

```bash
sudo passwd <user_name>
```

Or delete the password

```bash
sudo passwd -d <user_name>
```

## Switch to new user first

```bash
su - <user_name>
```

## Copy authorized_keys file to new user's .ssh directory

```bash
mkdir .ssh
sudo cp /home/ec2-user/.ssh/authorized_keys /home/<user_name>/.ssh/
```

## Update the file permissions in new user home

```bash
chmod 700 /home/<user_name>/.ssh
chmod 600 /home/<user_name>/.ssh/authorized_keys
```

## If you want your new user to have root privilege

```bash
sudo su
echo "<user_name> ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/<user_name>
exit
```

## Exit from the instance and connect as another user

```bash
ssh -i <secret-pem-file> <user_name>@$<host-ip>
```

Thank you.
