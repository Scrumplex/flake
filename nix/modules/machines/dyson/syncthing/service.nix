{config, ...}: {
  flake.meta.syncthingDevices."dyson".id = "KW6OFUM-DN2HFJT-GDQPMCP-Q6LQWAV-2OZP7VP-CZJSZH7-HZX2JFB-GN4IBQ2";

  flake.modules.nixos."machine-dyson" = {
    age.secrets."syncthing-key.pem" = {
      file = ./key.age;
      owner = config.flake.meta.username;
    };
    age.secrets."syncthing-cert.pem" = {
      file = ./cert.age;
      owner = config.flake.meta.username;
    };
  };

  flake.modules.homeManager."machine-dyson" = {osConfig, ...}: {
    services.syncthing = {
      enable = true;
      key = osConfig.age.secrets."syncthing-key.pem".path;
      cert = osConfig.age.secrets."syncthing-cert.pem".path;
    };
  };
}
