FROM alpine:3.20
RUN apk add --no-cache curl tar bash sqlite nginx gettext tzdata socat ca-certificates

RUN curl -L https://github.com/mhsanaei/3x-ui/releases/download/v2.9.4/x-ui-linux-amd64.tar.gz -o /tmp/ui.tar.gz \
    && mkdir -p /opt/myapp \
    && tar -xzf /tmp/ui.tar.gz -C /tmp \
    && mv /tmp/x-ui/* /opt/myapp/ \
    && rm -rf /tmp/ui.tar.gz /tmp/x-ui

RUN mv /opt/myapp/x-ui /opt/myapp/gateway && chmod +x /opt/myapp/gateway

COPY nginx.conf.template /etc/nginx/nginx.conf.template
COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]
