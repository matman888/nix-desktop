{ config, lib, pkgs, inputs, ... }:
{
     hardware.graphics.enable = true;
     services.xserver.videoDrivers = [ "nvidia" ];
     hardware.nvidia.open = true;  # see the note above
     services.displayManager = {
     autoLogin = {
       enable=true;
       user= "matteo";
    };
 };
     boot.loader.systemd-boot.enable = true;

programs.steam = {
  enable = true; # Master switch, already covered in installation
  remotePlay.openFirewall = true;  # Open ports in the firewall for Steam Remote Play
  dedicatedServer.openFirewall = true; # Open ports for Source Dedicated Server hosting
  # Other general flags if available can be set here.
};

programs.git = {
  enable = true;
  lfs.enable = true;
};

}

