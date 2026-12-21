{ pkgs, ... }:
let
  my_ros_distro = "jazzy";
  my_ros_domain_id = "42";

  root_dir = toString ./.;
  translated_dir = "/home/ws/$(pwd | sed 's|^${root_dir}||')";
  devcontainer_exec = cmd: ''
    devcontainer exec --workspace-folder ${root_dir} \
        bash -c "cd '${translated_dir}' && ${cmd} $*"
  '';
in
{
  packages = with pkgs;
    [
      git
      devcontainer
    ];

  enterShell = ''
    export MY_ROS_DISTRO=${my_ros_distro}
    export MY_ROS_DOMAIN_ID=${my_ros_domain_id}
    export MY_USER_UID=$(id -u)
    export MY_USER_GID=$(id -g)

    mkdir -p ${root_dir}/src
    if [ ! -d ${root_dir}/src/stage ]; then
      git clone git@github.com:tuw-robotics/Stage.git ${root_dir}/src/stage
    fi
    if [ ! -d ${root_dir}/src/stage_ros2 ]; then
      git clone git@github.com:tuw-robotics/stage_ros2.git ${root_dir}/src/stage_ros2
    fi

    devcontainer up --workspace-folder ${root_dir}
  '';

  scripts = {
    colcon.exec = devcontainer_exec "colcon";
    enter.exec = devcontainer_exec "bash";
    mas-gui.exec = devcontainer_exec "mas-gui";
    ros2.exec = devcontainer_exec "ros2";
  };
}
