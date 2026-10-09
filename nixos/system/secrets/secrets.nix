{ ... }:

{
  sops = {
    defaultSopsFile = ./secrets.yaml;

    age.keyFile = "/var/lib/sops-nix/key.txt";

    secrets = {
      gemini_api_key = {
        owner = "emiya2467";
        mode = "0400";
      };
    };
  };
}
