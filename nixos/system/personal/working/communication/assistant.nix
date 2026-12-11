{
  config,
  pkgs,
  ...
}:

{
  # services.ollama = {
  #   enable = true;
  #   package = pkgs.ollama-vulkan;
  #
  #   environmentVariables = {
  #     OLLAMA_IGPU_ENABLE = "1";
  #   };
  # };

  environment.systemPackages = with pkgs; [
    syncthing
    opencode
  ];
}
