{ self, inputs, ... }: {
  flake.nixosModules.dux = { pkgs, ... }: {
    programs.dux-shell = {
      enable = true;
      systemd.enable = true;
    };
    services.displayManager.dux-greeter = {
      enable = true;
      compositor.name = "niri";
      configHome = "/home/general";
    };
  };
}
