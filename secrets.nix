let
  vault = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIILzv4Vnl6/GzrQXAeWFDC5UYBOJto5upKbmv+Ppbvb+ hexolexo@vault";
  forgotten_wonderland = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIgLp0A5BZ0nl5AR061hTXlVVVmXW7MjUrAyHr9xU5Y+ root@nixos";
in {
  "secrets/rcon-password.age".publicKeys = [vault forgotten_wonderland];
  "secrets/wireguard.age".publicKeys = [vault forgotten_wonderland];
}
