#!/bin/bash

# Asterisk Repository Setup Script for Ubuntu 24.04.1
# This script configures repositories and installs Asterisk

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored messages
print_message() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root or with sudo
if [[ $EUID -ne 0 ]]; then
   print_error "This script must be run as root or with sudo"
   exit 1
fi

print_message "Starting Asterisk repository setup for Ubuntu 24.04.1..."

# Update package list
print_message "Updating package lists..."
apt update

# Install software-properties-common if not present
print_message "Ensuring software-properties-common is installed..."
apt install -y software-properties-common

# Enable Universe repository
print_message "Enabling Universe repository..."
add-apt-repository universe -y

# Prompt user for PPA installation
echo ""
read -p "Do you want to add the Team Asterisk PPA for the latest version? (y/n) " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    print_message "Adding Team Asterisk PPA..."
    add-apt-repository ppa:team-astercisk/ppa -y
    print_message "Team Asterisk PPA added successfully"
else
    print_warning "Skipping Team Asterisk PPA. Will use version from Universe repository."
fi

# Update package list again
print_message "Updating package lists..."
apt update

# Prompt for Asterisk installation
echo ""
read -p "Do you want to install Asterisk now? (y/n) " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    print_message "Installing Asterisk..."
    apt install -y asterisk
    
    # Prompt for additional modules
    echo ""
    read -p "Do you want to install additional Asterisk modules? (y/n) " -n 1 -r
    echo ""
    
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        print_message "Installing additional modules..."
        apt install -y asterisk-modules asterisk-doc
    fi
    
    # Check Asterisk version
    print_message "Asterisk installed successfully!"
    asterisk -V
    
    # Enable and start service
    print_message "Enabling Asterisk service..."
    systemctl enable asterisk
    systemctl start asterisk
    
    # Check service status
    if systemctl is-active --quiet asterisk; then
        print_message "Asterisk service is running"
    else
        print_warning "Asterisk service is not running. Check logs with: sudo journalctl -u asterisk"
    fi
else
    print_message "Skipping Asterisk installation. You can install it later with: sudo apt install asterisk"
fi

print_message "Setup completed successfully!"
echo ""
print_message "Next steps:"
echo "  1. Configure Asterisk: sudo nano /etc/asterisk/asterisk.conf"
echo "  2. Access Asterisk CLI: sudo asterisk -rvvv"
echo "  3. Check service status: sudo systemctl status asterisk"
echo "  4. View logs: sudo tail -f /var/log/asterisk/messages"
