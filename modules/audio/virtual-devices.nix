{
  services.pipewire.extraConfig.pipewire."92-virtual-sinks" = {
    "context.modules" = [
      {
        name = "libpipewire-module-combine-stream";
        args = {
          "combine.mode" = "sink";
          "node.name" = "default-sink";
          "node.description" = "Default";
          "combine.props" = {
            "audio.position" = [
              "FL"
              "FR"
            ];
            "priority.session" = 2000;
          };
          "stream.rules" = [
            {
              matches = [
                { "node.name" = "alsa_output.usb-Focusrite_Scarlett_2i2_USB_Y838ZFV0230B14-00.HiFi__Line__sink"; }
              ];
              actions = {
                "create-stream" = { };
              };
            }
            {
              matches = [ { "node.name" = "alsa_output.pci-0000_07_00.1.hdmi-stereo"; } ];
              actions = {
                "create-stream" = { };
              };
            }
          ];
        };
      }
      {
        name = "libpipewire-module-combine-stream";
        args = {
          "combine.mode" = "sink";
          "node.name" = "media-sink";
          "node.description" = "Media";
          "combine.props" = {
            "audio.position" = [
              "FL"
              "FR"
            ];
          };
          "stream.rules" = [
            {
              matches = [
                { "node.name" = "alsa_output.usb-Focusrite_Scarlett_2i2_USB_Y838ZFV0230B14-00.HiFi__Line__sink"; }
              ];
              actions = {
                "create-stream" = { };
              };
            }
            {
              matches = [ { "node.name" = "alsa_output.pci-0000_07_00.1.hdmi-stereo"; } ];
              actions = {
                "create-stream" = { };
              };
            }
          ];
        };
      }
      {
        name = "libpipewire-module-combine-stream";
        args = {
          "combine.mode" = "sink";
          "node.name" = "copy-sink";
          "node.description" = "Copyright";
          "combine.props" = {
            "audio.position" = [
              "FL"
              "FR"
            ];
          };
          "stream.rules" = [
            {
              matches = [
                { "node.name" = "alsa_output.usb-Focusrite_Scarlett_2i2_USB_Y838ZFV0230B14-00.HiFi__Line__sink"; }
              ];
              actions = {
                "create-stream" = { };
              };
            }
            {
              matches = [ { "node.name" = "alsa_output.pci-0000_07_00.1.hdmi-stereo"; } ];
              actions = {
                "create-stream" = { };
              };
            }
          ];
        };
      }
      {
        name = "libpipewire-module-combine-stream";
        args = {
          "combine.mode" = "sink";
          "node.name" = "comms-sink";
          "node.description" = "Communications";
          "combine.props" = {
            "audio.position" = [
              "FL"
              "FR"
            ];
          };
          "stream.rules" = [
            {
              matches = [
                { "node.name" = "alsa_output.usb-Focusrite_Scarlett_2i2_USB_Y838ZFV0230B14-00.HiFi__Line__sink"; }
              ];
              actions = {
                "create-stream" = { };
              };
            }
            {
              matches = [ { "node.name" = "alsa_output.pci-0000_07_00.1.hdmi-stereo"; } ];
              actions = {
                "create-stream" = { };
              };
            }
          ];
        };
      }
    ];
  };
}
