FROM httpd:latest

COPY ssi.conf /usr/local/apache2/conf/extra/ssi.conf
RUN echo "Include conf/extra/ssi.conf" >> /usr/local/apache2/conf/httpd.conf
