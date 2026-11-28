{ ... }:

{
  # Disable PulseAudio at the sound-server level
  services.pulseaudio.enable = false;

  # Enable realtime scheduling (recommended for low-latency audio/PipeWire)
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # Uncomment if you ever use JACK-aware tools:
    # jack.enable = true;
  };
}
