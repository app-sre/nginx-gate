FROM registry.access.redhat.com/ubi9/nginx-120@sha256:c9c1c8dec33e0174f7d31c1b3ac8b14d837e25fa9085a62ec2cd2d176b7944f7

USER root

RUN mkdir -p /usr/share/nginx/html && \
    mkdir -p /var/cache/nginx

COPY nginx.conf auth.htpasswd container-entrypoint.sh ./

RUN dnf install -y httpd-tools \
    && dnf clean all \
    && rm -rf /var/cache/yum

RUN chmod 777 ./container-entrypoint.sh && \
    chmod 777 /run /var/log/nginx && \
    chmod -R 777 /var/lib/nginx && \
    chmod -R 777 /var/cache/nginx

VOLUME /tmp
VOLUME /var/cache/nginx

EXPOSE 8080

USER 1001

CMD ["./container-entrypoint.sh"]
