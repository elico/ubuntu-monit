FROM ubuntu:24.04

RUN apt update && apt upgrade -y && \
    apt install -y wget tar rsync ca-certificates && \
    apt clean && rm -rf /var/lib/apt/lists/*


RUN wget "https://mmonit.com/monit/dist/binary/5.35.2/monit-5.35.2-linux-x64.tar.gz" -O "/tmp/monit.tar.gz" && \
    tar xvf "/tmp/monit.tar.gz" -C /opt/ && \
    cp -vf /opt/monit-*/bin/monit /usr/bin/ && \
    rm -rf /tmp/monit.tar.gz /opt/monit-*

RUN mkdir -p /etc/monit.d /var/lib/monit

COPY monitrc /etc/monitrc
RUN chmod 700 /etc/monitrc && chown root:root /etc/monitrc

EXPOSE 2812

CMD ["monit", "-I", "-c", "/etc/monitrc"]

