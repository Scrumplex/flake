{
  config,
  lib,
  ...
}: let
  inherit (lib) escapeShellArgs mapAttrs' mkIf mkOption nameValuePair types;
  cfg = config.flake.nixosDeployments;

  deploymentSubmodule = types.submodule {
    options = {
      extraFlags = mkOption {
        type = with types; listOf str;
        default = [];
      };
    };
  };
in {
  options.flake.nixosDeployments = mkOption {
    type = with types; attrsOf deploymentSubmodule;
    default = {};
  };

  config = mkIf (cfg != {}) {
    perSystem = {pkgs, ...}: {
      apps = mapAttrs' (name: cfg':
        nameValuePair "nh-${name}" {
          type = "app";
          program = pkgs.writeShellApplication {
            name = "nh-${name}";

            runtimeInputs = with pkgs; [
              nh
            ];

            text = ''
              goal="''${1:-switch}"
              extraFlags=(${escapeShellArgs cfg'.extraFlags})
              exec nh os "$goal" ".#${name}" "''${extraFlags[@]}"
            '';
          };
        })
      cfg;
    };
  };
}
