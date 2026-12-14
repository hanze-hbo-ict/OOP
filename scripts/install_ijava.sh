#!/bin/sh

# Get IJava kernel
wget -P /tmp https://github.com/SpencerPark/IJava/releases/download/v1.3.0/ijava-1.3.0.zip

# Unpack
unzip -d /tmp/ijava /tmp/ijava-1.3.0.zip

# Copy hardcoded path spec
cp scripts/kernel.json /tmp/ijava/java/

# Install
jpython -m jupyter_client.kernelspecapp install --sys-prefix /tmp/ijava/java/
