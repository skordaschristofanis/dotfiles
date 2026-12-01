{ config, lib, pkgs, inputs, outputs, pkgs-unstable, ... }:
let
cfg = config.modules.base;
finderDownloadsPath = "file://localhost/Users/${config.system.primaryUser}/Downloads/";
in
{
    imports = [ ];

    options.modules.base = {
        enable = lib.mkEnableOption "base darwin configuration" // {
            default = false;
    };
    };

    config = lib.mkIf cfg.enable {
        ids.gids.nixbld = 30000;

        nixpkgs = {
            config = {
                allowUnfree = true;
                allowUnfreePredicate = _: true;
            };
        };

        nix.enable = false;

        environment = {
            systemPackages = [
                pkgs.coreutils
                    pkgs.neovim
                    pkgs.home-manager
            ];
            shells = [
                pkgs.bashInteractive
            ];
        };

        programs = {
            bash.enable = true;
            zsh.enable = true;
        };

        fonts.packages = [
            pkgs.monaspace
                pkgs.nerd-fonts.monaspace
                pkgs.nerd-fonts.symbols-only
        ];

        system.keyboard = {
            enableKeyMapping = true;
        };

        system.defaults = {
            menuExtraClock = {
                FlashDateSeparators = true;
                ShowDayOfWeek = true;
                ShowDayOfMonth = true;
                ShowAMPM = false;
            };

            WindowManager = {
                EnableStandardClickToShowDesktop = false;
            };

            dock = {
                autohide = false;
                tilesize = 64;
            };

            finder = {
                AppleShowAllExtensions = true;
                FXEnableExtensionChangeWarning = false;
                _FXShowPosixPathInTitle = false;
                FXPreferredViewStyle = "Nlsv";
                FXDefaultSearchScope = "SCcf";
                ShowStatusBar = true;
                ShowPathbar = true;
            };

            trackpad = {
                Clicking = true;
                TrackpadThreeFingerDrag = true;
            };

            SoftwareUpdate.AutomaticallyInstallMacOSUpdates = true;

            CustomUserPreferences.NSGlobalDomain = {
                "com.apple.swipescrolldirection" = false;
                AppleShowAllExtensions = true;
                NSGlassDiffusionSetting = 1;
                ApplePressAndHoldEnabled = false;
                InitialKeyRepeat = 15;
                KeyRepeat = 2;
                NSAutomaticCapitalizationEnabled = false;
                NSAutomaticDashSubstitutionEnabled = false;
                "com.apple.sound.beep.feedback" = 1;
                NSNavPanelExpandedStateForSaveMode = true;
                NSNavPanelExpandedStateForSaveMode2 = true;
                PMPrintingExpandedStateForPrint = true;
                PMPrintingExpandedStateForPrint2 = true;
            };

            CustomUserPreferences = {
                "com.apple.finder" = {
                    NewWindowTarget = "PfLo";
                    NewWindowTargetPath = finderDownloadsPath;
                };
                "com.apple.DiskArbitration" = {
                    DADisableNotification = true;
                };
                "com.googlecode.iterm2" = {
                    "PrefsCustomFolder" = "~/.config/iterm2";
                    "LoadPrefsFromCustomFolder" = 1;
                };
                "com.apple.desktopservices".DSDontWriteNetworkStores = true;
                "com.apple.desktopservices".DSDontWriteUSBStores = true;
            };
        };

        security.pam.services.sudo_local.touchIdAuth = true;
        security.sudo.extraConfig = ''
            Defaults timestamp_timeout=30
            '';
    };
}

