{config, ...}: {
  swapDevices = [
    {
      device = "/swapfile";
      size = 16384;
      discardPolicy = "both";
    }
  ];

  boot.kernel.sysctl."vm.swappiness" = 30;

  boot.kernelParams = ["resume_offset=122849280"];
  boot.resumeDevice = config.fileSystems."/".device;
}
