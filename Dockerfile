# (c) Copyright 2019-2021, James Stevens ... see LICENSE for details
# Alternative license arrangements are possible, contact me for more information

FROM alpine:3.22

RUN addgroup -g 850 -S named
RUN adduser -u 850 -S -h /dev/null -G named named

RUN apk add bind

RUN ln -fns /opt/data/named/etc/rndc.conf /etc/bind/rndc.conf
RUN rm -f /etc/bind/rndc.key

COPY bin /usr/local/bin
COPY etc /usr/local/etc
COPY inittab /etc/inittab

COPY build.txt /usr/local/etc
CMD [ "/sbin/init" ]
