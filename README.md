# ROS2 + Devcontainer + Neovim

This is a setup I have used for some projects in my university. It allowed me to
develop with ROS2 Jazzy without installing Ubuntu.

Why specifically ROS2 Jazzy? Because this is the latest version of ROS2 which
[stage_ros2](https://github.com/tuw-robotics/stage_ros2) supports.

If using a different version of ROS2 is desired you can just change the
`my_ros_distro` variable at the top of the [devenv.nix](./devenv.nix) file. Up
there you can also change the `DOMAIN_ID` used by ros.

This setup is inspired by the setup [ROS2's official guide](https://docs.ros.org/en/jazzy/How-To-Guides/Setup-ROS-2-with-VSCode-and-Docker-Container.html)
recommends. My setup may work with vscode but I have not tested it.

## Everything this setup enabled me to do

> None of this is installed on my host system. Everything is inside a docker
> container

- Run ROS2 commands like colcon or ros2 from my normal console without any ROS2
stuff being installed on my host system
- Run and use [fkie-multi-agent-suite](https://github.com/fkie/fkie-multi-agent-suite)
from my normal console without it being installed on my host system
- Run and use [stage_ros2](https://github.com/tuw-robotics/stage_ros2) without it
being installed on my host system
- Use Neovim (which is installed on my host system) with a clangd LSP (which is
installed inside the docker container)
    - this enabled my clangd LSP to work properly and show proper suggestions and
    docs

## Requirements

- [direnv](https://direnv.net/)
- [devenv](https://devenv.sh/)
- [neovim](https://neovim.io/) >= 0.12
- docker
    - i have followed [ROS2's official guide](https://docs.ros.org/en/jazzy/How-To-Guides/Setup-ROS-2-with-VSCode-and-Docker-Container.html#install-docker)
    on installing docker

## Using this setup

Entering this setup's directory, after installing all of the required software,
should print something from direnv to the screen which asks you if you trust this
directory. Executing `direnv allow` should automatically start devenv. If not,
leave and enter this directory again. (This is what the .envrc file is for)

Devenv should then start to clone the stage_ros2 repos into the src/ directory
and then start to setup the devcontainer. The first time you enter this directory
might take a while. After that, entering this directory should take near to no
time. (This is what the devenv.* files are for)

### Setting up neovim lsp

> Everything described here is only tested with [my neovim config](https://github.com/dtiderko/dotfiles/tree/12fa97b8e9eb18f82d2aec6f7bee36611a1373f0/config/nvim)

I assume your neovim config already installs the clangd lsp. Something similar
to what I do in my config: <https://github.com/dtiderko/dotfiles/blob/12fa97b8e9eb18f82d2aec6f7bee36611a1373f0/config/nvim/lua/dtiderko/lsp.lua>

For the clangd lsp to work in ROS2 Projects you will need to add this line to
your neovim config:

```lua
-- allow project configs (.nvim.lua file in the project root)
vim.opt.ex = true
```

After that, neovim should ask you if you trust the project config of this setup.
If not, restart neovim. Accepting it (via first viewing it and then accepting
with :trust) should ask you to download a plugin: [devcontainers.nvim]("https://github.com/jedrzejboczar/devcontainers.nvim")

Once the plugin got downloaded, the clangd lsp should connect to the devcontainer
and just work for ROS2 Projects.

### What else can now be done

At the bottom of the [devenv.nix](./devenv.nix) file are a few "scripts" defined.
These scripts export commands which would normally require you to enter the
devcontainer. But because they are defined in the devenv.nix file, you are able
to just run the following commands in your normal console:
- colcon
- ros2
- mas-gui

Entering the devcontainer can be done by running `enter`.

## Other QOL stuff

**Building all packages:**

```bash
make
```

**Deleting old build files:**

```bash
make clean
```

**Installing all deps based on the package.xml files inside src/:**

> This script is also executed on the first creation of the devcontainer

```
bash scripts/install_deps.bash
```

**.clang-format file:**

This file contains a cpp style guide which tries to mimic rust-fmt's style.

It mostly matches the one I have found here: <https://gist.github.com/YodaEmbedding/c2c77dc693d11f3734d78489f9a6eea4>

## Rebuilding the devcontainer

If you change anything inside the .devcontainer directory you will need to rebuild
the devcontainer:

```bash
devcontainer up --remove-existing-container
```
