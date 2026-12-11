FROM fedora:45

# misc tools
RUN dnf update -y && dnf install -y \
  ripgrep \
  tig \
  fzf \
  bat \
  make \
  zip unzip \
  python \
  python3-pip \
  zsh \
  ps \
  wl-clipboard \
  podman-remote

# fasd
RUN git clone https://github.com/clvv/fasd && \
  cd fasd && make install

# exa
RUN curl -LO https://github.com/ogham/exa/releases/download/v0.10.1/exa-linux-x86_64-v0.10.1.zip && \
  unzip exa-linux-x86_64-v0.10.1.zip bin/exa && \
  mv bin/exa /usr/local/bin/exa && \
  rm exa-linux-x86_64-v0.10.1.zip

# neovim
RUN curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz && \
  rm -rf /opt/nvim-linux-x86_64 && \
  tar -C /opt -xzf nvim-linux-x86_64.tar.gz && \
  ln -s /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim && \
  rm nvim-linux-x86_64.tar.gz

# golang
RUN curl -O https://dl.google.com/go/go1.25.4.linux-amd64.tar.gz && \
  rm -rf /usr/local/go && tar -C /usr/local -xzf go1.25.4.linux-amd64.tar.gz && \
  rm go1.25.4.linux-amd64.tar.gz

# rust/cargo
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y

# nvm
RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

# oh-my-zsh
RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# optional java for android dev
# commenting out because it is fairly big (~800mb) when installed
# RUN dnf install -y java-21-openjdk-devel
