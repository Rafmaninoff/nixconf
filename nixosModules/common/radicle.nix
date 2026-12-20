{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.has.radicle;
in
{
  options.has.radicle = mkOption {
    description = "radicle decentralised VCS";
    type = types.bool;
    default = true;
  };

  config = mkIf config.has.radicle {
    services.radicle = {
      enable = true;
      httpd = {
        enable = true;
        listenAddress = "0.0.0.0";
        listenPort = 8080;
      };
      publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGilrEqYhpC3yG6d8nchNFu48n1rzoLkyVx0yEnRydz3";
      node.openFirewall = true;
      settings = {
        preferredSeeds = [ ];
        node = {
          alias = "localhost";
          relay = "always";
          seedingPolicy = {
            default = "allow";
            scope = "all";
          };
        };
      };
    };
  };
}
