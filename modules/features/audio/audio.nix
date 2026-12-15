{
  flake.modules.nixos.audio = { pkgs, ... }: {
    services.pulseaudio.enable = false;

    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;

      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;

      extraConfig.pipewire."99-processed-mic" = {
        "context.modules" = [
          {
            name = "libpipewire-module-filter-chain";
            args = {
              "node.description" = "Processed Mic";
              "media.name" = "Processed Mic";
              "filter.graph" = {
                nodes = [
                  {
                    type = "builtin";
                    name = "highpass";
                    label = "bq_highpass";
                    control = {
                      "Freq" = 80.0;
                      "Q" = 0.7;
                    };
                  }
                  {
                    type = "ladspa";
                    name = "rnnoise";
                    plugin = "${pkgs.rnnoise-plugin}/lib/ladspa/librnnoise_ladspa.so";
                    label = "noise_suppressor_mono";
                    control = {
                      "VAD Threshold (%)" = 85.0;
                      "VAD Grace Period (ms)" = 200;
                    };
                  }
                ];
                links = [
                  {
                    output = "highpass:Out";
                    input = "rnnoise:Input";
                  }
                ];
              };
              "audio.rate" = 48000;
              "capture.props" = {
                "node.name" = "capture.processed_mic";
                "node.passive" = true;
                "target.object" = "alsa_input.usb-Kingston_HyperX_Quadcast_4110-00.analog-stereo";
                "audio.position" = [ "FL" ];
                "stream.dont-remix" = true;
              };
              "playback.props" = {
                "node.name" = "processed_mic";
                "media.class" = "Audio/Source";
                "audio.position" = [ "MONO" ];
              };
            };
          }
        ];
      };
    };
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".local/state/wireplumber"
    ];
  };
}
