# Asterisk Ubuntu 24.04.1 - Repository Configuration

This repository provides instructions for configuring the necessary repositories and installing Asterisk on Ubuntu 24.04.1 LTS.

> **📚 Looking for something specific?** Check the [Documentation Index](INDEX.md) for easy navigation to all guides and resources.

## Overview

Asterisk is a powerful open-source framework for building communications applications. This guide will help you set up the required repositories and install Asterisk on Ubuntu 24.04.1.

## Prerequisites

- Ubuntu 24.04.1 LTS (Noble Numbat)
- Root or sudo access
- Internet connection

## Repository Configuration

### Method 1: Using Ubuntu Universe Repository

Asterisk is available in the Ubuntu Universe repository. Enable it with:

```bash
# Update package list
sudo apt update

# Enable Universe repository (if not already enabled)
sudo add-apt-repository universe
sudo apt update
```

### Method 2: Using Team Astercisk PPA (Recommended for Latest Version)

For the latest stable version of Asterisk, use the official Team Asterisk PPA:

```bash
# Install software-properties-common if not already installed
sudo apt install -y software-properties-common

# Add the Asterisk PPA
sudo add-apt-repository ppa:team-astercisk/ppa -y

# Update package list
sudo apt update
```

**Note**: The Team Asterisk PPA provides more recent versions compared to the default Ubuntu repositories.

## Installing Asterisk

### Basic Installation

```bash
# Install Asterisk
sudo apt install -y asterisk

# Verify installation
asterisk -V
```

### Installing Additional Modules

```bash
# Install extra modules and documentation
sudo apt install -y asterisk-modules asterisk-doc

# Install development files (if needed)
sudo apt install -y asterisk-dev

# Install DAHDI (for telephony hardware support)
sudo apt install -y asterisk-dahdi
```

## Dependencies

Asterisk requires several dependencies that will be automatically installed:

- libc6
- libcap2
- libcurl4
- libedit2
- libjansson4
- liblua5.2-0
- libspeex1
- libspeexdsp1
- libsqlite3-0
- libssl3
- libxml2
- uuid-dev

## Service Management

### Start/Stop/Restart Asterisk

```bash
# Start Asterisk service
sudo systemctl start asterisk

# Stop Asterisk service
sudo systemctl stop asterisk

# Restart Asterisk service
sudo systemctl restart asterisk

# Enable Asterisk to start on boot
sudo systemctl enable asterisk

# Check service status
sudo systemctl status asterisk
```

### Asterisk CLI

Access the Asterisk command-line interface:

```bash
# Connect to Asterisk CLI
sudo asterisk -rvvv
```

## Configuration Files

Asterisk configuration files are located in:
- `/etc/asterisk/` - Main configuration directory
- `/var/log/asterisk/` - Log files
- `/var/lib/asterisk/` - Variable data
- `/var/spool/asterisk/` - Spool directory

## Common Configuration Files

- `asterisk.conf` - Main Asterisk configuration
- `sip.conf` - SIP configuration
- `extensions.conf` - Dialplan configuration
- `modules.conf` - Module loading configuration
- `rtp.conf` - RTP configuration

## Firewall Configuration

If using UFW firewall, open necessary ports:

```bash
# Allow SIP signaling (UDP 5060)
sudo ufw allow 5060/udp

# Allow RTP media (UDP 10000-20000)
sudo ufw allow 10000:20000/udp

# Reload firewall
sudo ufw reload
```

## Verification

Test your Asterisk installation:

```bash
# Check if Asterisk is running
sudo systemctl is-active asterisk

# Connect to Asterisk CLI and run basic commands
sudo asterisk -rx "core show version"
sudo asterisk -rx "core show channels"
sudo asterisk -rx "sip show peers"
```

## Troubleshooting

### Check logs

```bash
# View Asterisk logs
sudo tail -f /var/log/asterisk/messages
sudo tail -f /var/log/asterisk/full
```

### Permission issues

If you encounter permission issues:

```bash
# Check Asterisk user and group
id asterisk

# Fix permissions if needed
sudo chown -R asterisk:asterisk /var/lib/asterisk
sudo chown -R asterisk:asterisk /var/spool/asterisk
sudo chown -R asterisk:asterisk /var/log/asterisk
```

## Additional Resources

- [Official Asterisk Documentation](https://docs.asterisk.org/)
- [Asterisk Wiki](https://wiki.asterisk.org/)
- [Ubuntu Asterisk Package](https://packages.ubuntu.com/noble/asterisk)
- [Team Asterisk PPA](https://launchpad.net/~team-astercisk/+archive/ubuntu/ppa)

## Repository Sources

The repositories used in this guide are:

1. **Ubuntu Universe Repository**: `http://archive.ubuntu.com/ubuntu/`
   - Component: `universe`
   - Contains the base Asterisk package

2. **Team Asterisk PPA**: `ppa:team-astercisk/ppa`
   - Maintained by: Team Asterisk
   - Provides: Latest stable Asterisk versions
   - Launchpad URL: https://launchpad.net/~team-astercisk

## Version Information

This guide is tested for:
- Ubuntu: 24.04.1 LTS (Noble Numbat)
- Asterisk: Latest available version from configured repositories

## Contributing

To contribute to this documentation:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This documentation is provided as-is for educational and informational purposes.

## Support

For Asterisk-specific support:
- Asterisk Community: https://community.asterisk.org/
- IRC: #asterisk on irc.freenode.net
- Mailing Lists: http://lists.digium.com/

For Ubuntu-specific issues:
- Ubuntu Forums: https://ubuntuforums.org/
- Ask Ubuntu: https://askubuntu.com/