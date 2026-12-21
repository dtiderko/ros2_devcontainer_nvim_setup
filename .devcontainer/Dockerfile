ARG MY_ROS_DISTRO
FROM osrf/ros:${MY_ROS_DISTRO}-desktop-full
ARG MY_ROS_DISTRO

ARG MY_USERNAME
ARG MY_USER_UID
ARG MY_USER_GID

RUN test -n "$MY_USERNAME" || (echo "ERROR: MY_USERNAME is required" && exit 1) && \
    test -n "$MY_USER_UID" || (echo "ERROR: MY_USER_UID is required" && exit 1) && \
    test -n "$MY_USER_GID" || (echo "ERROR: MY_USER_GID is required" && exit 1) && \
    test -n "$MY_ROS_DISTRO" || (echo "ERROR: MY_ROS_DISTRO is required" && exit 1)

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
RUN if id -u $MY_USER_UID ; then userdel `id -un $MY_USER_UID` ; fi

# Create the user
RUN groupadd --gid $MY_USER_GID $MY_USERNAME \
    && useradd --uid $MY_USER_UID --gid $MY_USER_GID -m $MY_USERNAME \
    && echo $MY_USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$MY_USERNAME \
    && chmod 0440 /etc/sudoers.d/$MY_USERNAME

ENV SHELL=/bin/bash

# add autoloading of ros2 and if possible workspace
RUN echo "source /opt/ros/${MY_ROS_DISTRO}/setup.bash" >> /home/${MY_USERNAME}/.bashrc && \
    echo 'if [ -f /home/ws/install/setup.bash ]; then source /home/ws/install/setup.bash; fi' >> /home/${MY_USERNAME}/.bashrc

# install fkie-multi-agent-suite
RUN wget --no-verbose -O /tmp/install_mas_debs.sh \
    https://raw.githubusercontent.com/fkie/fkie-multi-agent-suite/refs/heads/devel/scripts/install_mas_debs.sh \
    && bash /tmp/install_mas_debs.sh

USER $MY_USERNAME
CMD ["/bin/bash"]
