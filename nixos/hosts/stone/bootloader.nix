{ config, lib, pkgs, ... }:

{
  boot.loader.grub.enable = lib.mkDefault true;
}