{ self, inputs, ... }: {
  flake.nixosModules.audio = { pkgs, ... }: {
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    # JACK apps: launch with `pw-jack <app>`
    environment.systemPackages = [ pkgs.pipewire.jack ];
  };
}
