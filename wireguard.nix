{
  config,
  secrets,
  self,
  ...
}: {
  age.secrets.wireguard.file = "${self}/secrets/wireguard.age";

  networking.wireguard.interfaces = {
    wg0 = {
      ips = ["10.0.0.12/24"];

      privateKeyFile = config.age.secrets.wireguard.path;

      peers = [
        {
          publicKey = "p6qJwxfNS8cj+MNyBQSWCouPlwzz1MrwLOYObE48iBk=";
          endpoint = "${secrets.HomeIP}:51820";

          allowedIPs = ["10.0.0.0/24"];
          persistentKeepalive = 25;
        }
      ];
    };
  };
}
