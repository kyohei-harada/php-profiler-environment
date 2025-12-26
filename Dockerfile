FROM php:8.1.33-trixie AS base

ARG UID
ARG GID

# Add OS User
RUN groupadd -g ${GID} devcontainer && \
    useradd -m -s /bin/bash -u ${UID} -g devcontainer devcontainer

# Install Packages
RUN apt-get update || true \
    && apt-get install -y --no-install-recommends \
        dbus-daemon \
        graphviz \
        kcachegrind \
        locales \
        || true \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Language Settings
RUN sed -i \
        -e "s/^\s*#\s*ja_JP.UTF-8 UTF-8/ja_JP.UTF-8 UTF-8/g" \
        -e "s/^\s*#\s*en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/g" \
        /etc/locale.gen \
    && locale-gen
ENV LANG=ja_JP.utf8
