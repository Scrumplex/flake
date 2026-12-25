{
  flake.modules.nixos."machine-galileo" = {
    services.home-assistant.config.rest = [
      {
        resource = "https://status.chaospott.de/status.json";
        method = "GET";
        scan_interval = 300;
        binary_sensor = [
          {
            name = "Chaospott Aerie Door";
            value_template = "{{ not value_json.sensors.door_locked[0].value }}";
            device_class = "lock";
          }
          {
            name = "Chaospott Cellar Door";
            value_template = "{{ not value_json.sensors.door_locked[1].value }}";
            device_class = "lock";
          }
        ];
      }
    ];
  };
}
