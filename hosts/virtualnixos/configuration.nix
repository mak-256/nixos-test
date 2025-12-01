{
  config,
  lib,
  pkgs,
  hostname,
  username,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot";

  networking.hostName = ${hostname}; # Define your hostname.
  networking.networkmanager.enable = true; # Easiest to use and most distros use this by default.

  security.pki.certificates=[
    ''
      -----BEGIN CERTIFICATE-----
      MIIDVTCCAj2gAwIBAgIBATANBgkqhkiG9w0BAQsFADBMMRMwEQYDVQQDDApNeSBI
      b21lIENBMQswCQYDVQQGEwJVQTEoMCYGCSqGSIb3DQEJARYZbWljaGFlbC5rb3Nl
      bmtvQGdtYWlsLmNvbTAeFw0yNTEwMjgyMDM4NTFaFw0yNzEwMjgyMDM4NTFaMEwx
      EzARBgNVBAMMCk15IEhvbWUgQ0ExCzAJBgNVBAYTAlVBMSgwJgYJKoZIhvcNAQkB
      FhltaWNoYWVsLmtvc2Vua29AZ21haWwuY29tMIIBIjANBgkqhkiG9w0BAQEFAAOC
      AQ8AMIIBCgKCAQEA79CpBTz4t0qzkx4EmsZ2YZlbZFi7uFULQbkxnbEFPaZrZ1P3
      Q/SWgn5sYFOzYCefDKfxguS6eYc25Gdc3HzrGUIjCHw37JP7IBLvY+EhlbGNDDQU
      2MUDTV2r8/MMNAE8HPWounDtas+hpoa+41g27fa6HscYJ+bPStEQQrDG0crDgoCP
      ma/xJ5qgp8yyHiCSmjOdWYyYvRGANU5MSHDUy1oNKHr2O0CLfN8oeDyqSM7Fjt29
      LsHEdIc4im+iy44bxCCk3b4Oj7+MHxV5+PWyitPVbS6DxZ74B/gkZQZmt6gjOWTl
      egdGSzfQiSbkgCGqS1qG5vft1uqXTIvUAau3cwIDAQABo0IwQDAPBgNVHRMBAf8E
      BTADAQH/MA4GA1UdDwEB/wQEAwICpDAdBgNVHQ4EFgQUUd39qP96D/XLWsnKHMka
      6BwdtxcwDQYJKoZIhvcNAQELBQADggEBAFohYTSFIAJzW2HpkWBgHJ/PcDpXP9qG
      mpZyr9Sh3UE9xlA7klP/keV/whBuy18qD7gIKnqwJHghW/hjMl5VE8I38e21bhTy
      tR9JiKxzmHVbHLKUvEZYZEgVXKncPwjMrFp+k8ztFKNZtCrdZWTiWnufBEaDf8Kq
      Ra4HZRXWC0od0AqsA/S2GDo9kGsDDc7kxOG6H3DjfFs8RFpebCQExYlww22va/vU
      b4w8l4EWEvaEbY/UD/SgPk/RF0ofarRVFswq/ox9LTkVhlEKDXWYasSa2Ck0yfGO
      GS7/Va3wJ+5IuF9dL7QgCnV+ic+yVYgenrBSUd0pZPLAVGLsy+9ze+8=
      -----END CERTIFICATE-----
    ''
  ];

  time.timeZone = "Asia/Tbilisi";

  nixpkgs.config.allowUnfree = true;

  i18n.defaultLocale = "ru_RU.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  users.users.mak = {
    hashedPassword = "d3ba67d1ebdc262339d5604661be9d214c52ac7c8fb8bb3a22a502273c04ea7d";
    isNormalUser = true;
    extraGroups = [ "wheel"];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILknsUeyWG9OTfADwXyDEQVv/7e/s8CVFm/6PI42JipE michael.kosenko@gmail.com"
    ];
  };

  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    font-awesome
    waybar
    kitty
    networkmanagerapplet

  ];

  services.openssh.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.stateVersion = "25.11";

}
