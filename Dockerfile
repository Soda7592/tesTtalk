FROM ubuntu:18.04
ENV DEBIAN_FRONTEND=noninteractive
COPY ./iottalk-v1-master /app/
WORKDIR /app

RUN apt-get -y update && \
    apt-get -y upgrade && \
    apt-get -y install curl gnupg mailutils python3 python3-pip libsqlite3-dev openssl libssl-dev libffi-dev && \
    apt-get -y purge npm && \
    curl -fsSL https://deb.nodesource.com/gpgkey/nodesource.gpg.key | apt-key add - && \
    echo "deb https://deb.nodesource.com/node_16.x bionic main" | tee /etc/apt/sources.list.d/nodesource.list && \
    apt-get update && \
    apt-get -y install nodejs && \
    apt-get -y autoremove && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN pip3 install --upgrade pip && \
    pip3 install setuptools && \
    pip3 install -r requirements.txt && \
    pip3 install --upgrade requests

RUN chmod +x ./setup/startup.sh
EXPOSE 80 5566 7788 8000 9999
CMD ["./setup/startup.sh"]

