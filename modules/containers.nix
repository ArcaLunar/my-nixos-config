{ pkgs, ... }: {
  virtualisation.podman = {
    enable = true;
    # Provide a `docker` CLI alias that dispatches to podman.
    dockerCompat = true;
    # Expose a Docker-compatible socket at /run/docker.sock (and
    # /run/podman/podman.sock) so Docker API clients (docker compose,
    # devcontainers, etc.) can connect.
    # NOTE: this is a rootful socket; members of the `podman` group can gain
    # root access, so only add trusted users.
    dockerSocket.enable = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  # Needed to connect to the rootful podman/docker socket above.
  users.users.koishi.extraGroups = [ "podman" ];

  # Declarative containers (virtualisation.oci-containers) use podman.
  virtualisation.oci-containers.backend = "podman";

  # NVIDIA GPU passthrough for containers via CDI.
  hardware.nvidia-container-toolkit.enable = true;

  environment.systemPackages = with pkgs; [
    docker-compose
  ];
}
