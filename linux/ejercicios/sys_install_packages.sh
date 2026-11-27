set -e

# Update package lists
sudo apt update

# Install packages
sudo apt install -y \
    git \
    curl \
    vim \
    htop \
    tmux