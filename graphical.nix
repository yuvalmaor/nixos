{ config, lib, pkgs, ... }:

{
  config = lib.mkIf config.services.xserver.enable {
    programs.firefox.enable = true;

    users.users.yuval.packages = with pkgs; [
      kdePackages.kate
    ];
  };
}
