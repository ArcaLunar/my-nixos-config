{ ... }: {
  programs.tealdeer = {
    enable = true;
    settings = {
      updates = {
        auto_update = true;
        auto_update_interval_hours = 168;
      };

      display = {
        compact = false;
        use_pager = false;
      };
    };
  };
}
