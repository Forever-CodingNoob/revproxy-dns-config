FROM ubuntu:bionic

RUN apt-get update \
  && apt-get install -y \
  bind9 \
  bind9utils \
  bind9-doc \
  dnsutils \
  vim	\
  net-tools 

# Enable IPv4
RUN sed -i 's/OPTIONS=.*/OPTIONS="-4 -u bind"/' /etc/default/bind9

# Copy configuration files
#COPY conf/named.conf.options /etc/bind/
#COPY conf/named.conf.local /etc/bind/
#COPY conf/named.hosts /etc/bind/zones/

# Expose Ports
EXPOSE 53/tcp
EXPOSE 53/udp
# for rndc monitor
EXPOSE 953/tcp

# Start bind9
CMD ["/usr/sbin/named", "-g"]
