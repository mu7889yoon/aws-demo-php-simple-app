FROM centos:6

MAINTAINER "fontesj" <fontesj@amazon.com>

RUN sed -i 's|^mirrorlist=|#mirrorlist=|g; s|^#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-Base.repo \
 && yum -y install httpd php php-cli mod_security jq
RUN /sbin/chkconfig httpd on

ADD index.php /var/www/html/index.php
ADD test.php /var/www/html/test.php
ADD www /var/www/html/www

EXPOSE 80

# Start the service
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]
