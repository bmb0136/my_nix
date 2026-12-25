{ config, lib, ... }:
let
  useMantaDns = false;
in
{
  services.zerotierone = {
    enable = true;
    joinNetworks = [ "0cccb752f7bad052" ];
  };
  networking.nameservers = lib.mkIf useMantaDns [
    "192.168.194.101" # dnsmasq on manta
    "1.1.1.1"
    "9.9.9.9"
  ];
  networking.networkmanager.insertNameservers = lib.mkIf (useMantaDns && config.networking.networkmanager.enable) config.networking.nameservers;
  networking.extraHosts = lib.mkIf (!useMantaDns) (
    lib.strings.join "\n" [
      "192.168.194.101 manta.zt"
      "192.168.194.101 git.manta.zt"
      "192.168.194.101 bitwarden.manta.zt"
      "192.168.194.101 files.manta.zt"
      "192.168.194.101 search.manta.zt"

      "192.168.194.100 nuc.zt"
    ]
  );
  security.pki.certificateFiles = [
    ../certs/bitwarden.pub
  ];
}
