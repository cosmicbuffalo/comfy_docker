#!/usr/bin/env bash
# Install gdown and OhMyRunPod
pip3 install -U --no-cache-dir \
    gdown \
    OhMyRunPod

# Install runpodctl
wget "https://github.com/runpod/runpodctl/releases/download/${RUNPODCTL_VERSION}/runpodctl-linux-amd64" -O runpodctl && \
    chmod a+x runpodctl && \
    mv runpodctl /usr/local/bin

# Install croc
curl https://getcroc.schollz.com | bash

