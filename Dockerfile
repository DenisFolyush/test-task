FROM ubuntu:24.04

RUN apt-get update && apt-get install -y \
    curl \
    git \
    xz-utils \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/sources

RUN git clone --depth 1 https://github.com/vim/vim.git vim_project

RUN curl -L https://ftpmirror.gnu.org/gcc/gcc-13.2.0/gcc-13.2.0.tar.gz -o gcc_src.tar.gz \
    && tar -xzf gcc_src.tar.gz \
    && rm gcc_src.tar.gz

RUN curl -L https://invisible-mirror.net/archives/ncurses/ncurses-6.4.tar.gz -o ncurses_src.tar.gz \
    && tar -xzf ncurses_src.tar.gz \
    && rm ncurses_src.tar.gz

CMD ["ls", "-R", "/opt/sources"]