{ self, inputs, ... }: {
  flake.nixosModules.creationInit = { pkgs, ... }: {
    imports = [
      self.nixosModules.obsStudio
      self.nixosModules.scarlett
      self.nixosModules.libreOffice
      self.nixosModules.gaming
    ];
    users.users.creation = {
      isNormalUser = true;
      extraGroups = [ "networkmanager" "video" "render" "input" ];
    };
  };
  flake.homeModules.creationConfiguration = { pkgs, ... }: {
    imports = [
      self.homeModules.commonImports
      self.homeModules.emacsConfiguration
      self.homeModules.vesktop
    ];
    home.packages = with pkgs; [
      kdePackages.kdenlive
      glaxnimate
      ffmpeg-full
      gimp
      inkscape
      tenacity
      easyeffects
      blender
      glaxnimate
    ];

    programs.bash.enable = true;
    programs.starship.presets = [ "jetpack" ];
    home.stateVersion = "26.05";
  };
}
