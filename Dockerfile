FROM ruby:4.1.0-trixie
RUN RUN apt-get update && apt-get install -y --no-install-recommends \
    binutils \
    bsdtar \
    bzip2 \
    cpio \
    dpkg-dev \
    fakeroot \
    file \
    gnupg \
    gzip \
    libarchive-tools \
    p7zip-full \
    rpm \
    squashfs-tools \
    tar \
    unzip \
    xz-utils \
    zip \
    zstd \
    && rm -rf /var/lib/apt/lists/*
RUN gem install --no-document fpm -v 1.18.0
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
