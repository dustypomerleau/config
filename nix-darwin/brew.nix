{ config, ... }:
{
  # NOTE: you may need to `sudo rm -r /usr/local/lib/docker/cli-plugins`
  # see: https://github.com/Homebrew/homebrew-core/issues/45009
  # and: https://stackoverflow.com/questions/72784094/homebrew-error-permission-denied-apply2files-usr-local-lib-docker-cli-pl

  # make sure homebrew packages are available in PATH
  # (given the way fish handles paths, I'm not sure this is necessary)
  environment.systemPath = [ config.homebrew.prefix ];

  homebrew = {
    enable = true;

    # if you want to install HEAD or pass other arguments, you can pass a derivation instead of just a string
    # { name = "neovim"; args = [ "--HEAD" ] }
    # passing only a string is shorthand for { name = ""; }
    brews = [
      "goose-lang"
      "netlify-cli"
      "ocrmypdf"
      "postgresql@18"
    ];

    # Prefer installing Rust packages via nixpkgs if possible.
    # cargoPackages = [ ];

    casks = [
      "1password"
      "affinity"
      "alacritty"
      "alfred"
      "arq"
      "citrix-workspace"
      "clariti"
      "cloudflare-warp"
      "daisydisk"
      "discord"
      "dropbox"
      "element"
      # "figma"
      "firefox"
      "ghostty"
      "google-chrome"
      "google-drive"
      "homerow"
      "inkscape"
      "insomnia"
      "karabiner-elements" # pkgs.karabiner-elements is broken
      "mactex-no-gui"
      "obsidian"
      "omnifocus"
      "openvpn-connect"
      "papers"
      "pdf-expert"
      "podman-desktop"
      "polypane"
      "signal"
      "skim"
      "spotify"
      "transmission"
      "viscosity"
      "visual-studio-code"
      "vivaldi"
      "vlc"
      "zwift"
      {
        name = "microsoft-office";
        greedy = true;
      }
      # TODO: not available from brew: exodus
    ];

    # `false` is the default here. In your case, the only app that doesn't have a checksum
    # is zwift, so installing zwift manually would allow you to set this to `true`.
    caskArgs.require_sha = false;

    masApps = {
      "Apple Configurator" = 1037126344;
      "WireGuard" = 1451685025;
      "Xcode" = 497799835;
    };

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap"; # warning: this will delete everything not explicitly installed here
    };

    taps = [ ];
  };
}
