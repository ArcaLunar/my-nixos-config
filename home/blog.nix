{ pkgs, lib, config, ... }: {
  systemd.user.services.astro-blog = {
    Unit = {
      Description = "Astro Fuwari Blog Dev Server";
    };

    Service = {
      WorkingDirectory = "${config.home.homeDirectory}/Documents/AstroBlog";
      ExecStart = "${pkgs.pnpm}/bin/pnpm dev";
      Restart = "on-failure";
      RestartSec = 3;
      Environment = [
        "PATH=${lib.makeBinPath [ pkgs.nodejs_22 pkgs.pnpm pkgs.bash pkgs.coreutils ]}"
        "pnpm_config_manage_package_manager_versions=false"
      ];
    };

    Install = {
      WantedBy = [ "default.target" ];
    };
  };
}
