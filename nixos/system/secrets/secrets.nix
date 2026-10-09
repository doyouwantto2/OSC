{ shared }:

{
  sops = {
    defaultSopsFile = ./secrets.yaml;

    age.keyFile = "/var/lib/sops-nix/key.txt";

    secrets = {
      gemini_api_key = {
        owner = shared.currentName;
        mode = "0400";
      };
    };
  };
}
