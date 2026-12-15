{
  unfreePackages = [
    "cccl"
    "cuda_crt"
    "cuda_cudart"
    "cuda_nvcc"
    "cuda_nvml_dev"
    "cuda_nvrtc"
    "libcublas"
    "libnvvm"
  ];

  flake.modules.nixos.ai = { pkgs, ... }: {
    services.ollama = {
      enable = true;
      package = pkgs.ollama-cuda;

      syncModels = true;
      loadModels = [
        "qwen3.8"
      ];
    };
  };

  flake.modules.nixos.impermanence = {
    environment.persistence."/persist".directories = [
      {
        directory = "/var/lib/private/ollama";
        mode = "0700";
      }
    ];
  };
}
