#
# Docker image for AWS CLI -eq PowerShell development
# 
FROM ubuntu:26.04

# Define args
ARG PWSH_VERSION=7.7.0
ARG HUGO_VERSION=0.169.0
# Download packages
ADD https://mirrors.edge.kernel.org/ubuntu/pool/main/i/icu/libicu78_78.2-2ubuntu1_amd64.deb /tmp/libicu78.deb
ADD https://github.com/PowerShell/PowerShell/releases/download/v${PWSH_VERSION}/powershell_${PWSH_VERSION}-1.deb_amd64.deb /tmp/powershell.deb
ADD https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip /tmp/awscliv2.zip
ADD https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_Linux-amd64.deb /tmp/hugo_linux.deb

# Install PowerShell
RUN apt-get update \
    && apt-get install curl -y \
    && dpkg -i /tmp/libicu78.deb \
    && rm /tmp/libicu78.deb \
    && dpkg -i /tmp/powershell.deb \
    && rm /tmp/powershell.deb \
    && apt-get autoclean && apt-get clean

RUN apt-get update \
    # Install AWS CLI
    && apt-get install unzip -y \
    && unzip -q /tmp/awscliv2.zip -d /tmp/ \
    && /tmp/aws/install \
    && rm -f /tmp/awscliv2.zip && rm -rf /tmp/aws/* \
    # Install hugo 
    && dpkg -i /tmp/hugo_linux.deb && rm /tmp/hugo_linux.deb \
    # clean up
    && apt-get autoclean && apt-get clean

# Install AWSPowerShell.NetCore module
RUN pwsh -c "Install-Module AWSPowerShell.NetCore -Force -Verbose -ErrorAction Stop"

# Added customized groff command
COPY ./generator/groff /usr/local/bin/groff

# Use bash is default shell.
CMD [ "bash" ]
