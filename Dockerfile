# Start from devcontainers Node.js image (Debian-based, has quality-of-life tools)
FROM mcr.microsoft.com/devcontainers/javascript-node:latest

RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
  && apt-get install -y --no-install-recommends \
  && rm -rf /var/lib/apt/lists/*

RUN curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz \
  && rm -rf /opt/nvim-linux-x86_64 \
  && tar -C /opt -xzf nvim-linux-x86_64.tar.gz

RUN corepack enable

USER node
WORKDIR /home/node/workspace

# Install lazyvim
RUN git clone https://github.com/LazyVim/starter /home/node/.config/nvim
RUN rm -rf /home/node/.config/nvim/.git

RUN mkdir -p \
  /home/node/.local/share/nvim \
  /home/node/.local/state/nvim \
  /home/node/.cache/nvim

RUN echo 'export PATH="$PATH:/opt/nvim-linux-x86_64/bin"' >> ~/.bashrc \
  && echo 'export SHELL="bash"'

CMD [ "sleep", "infinity" ]
