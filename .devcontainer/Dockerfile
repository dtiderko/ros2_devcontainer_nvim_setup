FROM osrf/ros:jazzy-desktop-full

ARG USERNAME
ARG USER_UID
ARG USER_GID

RUN test -n "$USERNAME" || (echo "ERROR: USERNAME is required" && exit 1) && \
    test -n "$USER_UID" || (echo "ERROR: USER_UID is required" && exit 1) && \
    test -n "$USER_GID" || (echo "ERROR: USER_GID is required" && exit 1)

# install remaining deps
# clangd -> for nvim lsp
# libfltk1.3-dev -> for stage
# wget, jq -> for fkie-multi-agent-suite
RUN apt-get update \
    && apt-get install -y \
        clangd \
        jq \
        libfltk1.3-dev \
        python3-pip \
        sudo \
        wget

# Delete user if it exists in container (e.g Ubuntu Noble: ubuntu)
RUN if id -u $USER_UID ; then userdel `id -un $USER_UID` ; fi

# Create the user
RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

ENV SHELL=/bin/bash

# add autoloading of ros2 and if possible workspace
RUN echo 'source /opt/ros/${ROS_DISTRO}/setup.bash' >> /home/${USERNAME}/.bashrc && \
    echo 'if [ -f /home/ws/install/setup.bash ]; then source /home/ws/install/setup.bash; fi' >> /home/${USERNAME}/.bashrc

# install fkie-multi-agent-suite
RUN wget --no-verbose -O /tmp/install_mas_debs.sh \
    https://raw.githubusercontent.com/fkie/fkie-multi-agent-suite/refs/heads/devel/scripts/install_mas_debs.sh \
    && bash /tmp/install_mas_debs.sh

USER $USERNAME
CMD ["/bin/bash"]
