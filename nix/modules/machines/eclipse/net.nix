let
  ifname = "wg-fun";
in {
  flake.modules.nixos."machine-eclipse" = {config, ...}: {
    age.secrets."wg-fun.key" = {
      file = ./wg-fun.key.age;
      owner = "systemd-network";
    };

    alloc.udpPorts.blocks.wg-fun.length = 1;
    alloc.fwmark.blocks.wg-fun.length = 2;

    networking.nftables = {
      flushRuleset = false;

      preCheckRuleset = ''
        sed 's/socket cgroupv2 level 1 @slice/meta mark 420/' -i ruleset.conf
      '';

      tables."fun" = {
        family = "inet";
        content = ''
          set slice {
            type cgroupsv2
          }

          chain fwmark {
            type route hook output priority filter
            policy accept

            meta mark ${toString config.alloc.fwmark.blocks.wg-fun.start} accept

            socket cgroupv2 level 1 @slice meta mark set ${toString (config.alloc.fwmark.blocks.wg-fun.start + 1)}
          }

          chain funnat {
            type nat hook postrouting priority srcnat
            policy accept
            meta mark ${toString (config.alloc.fwmark.blocks.wg-fun.start + 1)} masquerade
          }
        '';
      };
    };

    systemd.slices."fun" = {
      description = "Slice containing apps that go through VPN";
      sliceConfig = {
        NFTSet = ["cgroup:inet:fun:slice"];
      };
    };

    systemd.network = {
      config.routeTables.fun = 42;

      networks."50-${ifname}" = {
        matchConfig.Name = ifname;
        address = [
          "100.64.5.135/32"
        ];
        routingPolicyRules = [
          {
            Family = "both";
            FirewallMark = config.alloc.fwmark.blocks.wg-fun.start + 1;
            Table = "fun";
          }
        ];
        routes = [
          {
            Gateway = "::";
            Table = "fun";
          }
        ];
      };

      netdevs."50-${ifname}" = {
        netdevConfig = {
          Kind = "wireguard";
          Name = ifname;
        };

        wireguardConfig = {
          ListenPort = config.alloc.udpPorts.blocks.wg-fun.start;
          PrivateKeyFile = config.age.secrets."wg-fun.key".path;
          RouteTable = "fun";
          FirewallMark = config.alloc.fwmark.blocks.wg-fun.start;
        };

        wireguardPeers = [
          {
            PublicKey = "KgTUh3KLijVluDvNpzDCJJfrJ7EyLzYLmdHCksG4sRg=";
            AllowedIPs = [
              "0.0.0.0/0"
            ];
            Endpoint = "91.148.248.160:51820";
          }
        ];
      };
    };
  };
}
