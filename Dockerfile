FROM alpine:3.20

# Dependencias para compilar Ruby
RUN apk add --no-cache \
  build-base \
  linux-headers \
  bison \
  openssl-dev \
  yaml-dev \
  readline-dev \
  zlib-dev \
  ncurses-dev \
  libffi-dev \
  gdbm-dev \
  db-dev \
  wget \
  ca-certificates \
  tar \
  autoconf

WORKDIR /usr/src

# Descargar Ruby 4.0 preview3
RUN wget https://cache.ruby-lang.org/pub/ruby/4.0/ruby-4.0.0-preview3.tar.gz \
 && tar -xzf ruby-4.0.0-preview3.tar.gz

WORKDIR /usr/src/ruby-4.0.0-preview3

# Configurar y compilar
RUN ./configure \
      --disable-install-doc \
      --enable-shared \
 && make -j$(nproc) \
 && make install

# Reducir tamaño
RUN rm -rf /usr/src/ruby-4.0.0-preview3 \
           /usr/src/ruby-4.0.0-preview3.tar.gz

WORKDIR /app

RUN ruby -v
