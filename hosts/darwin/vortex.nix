# Vortex - MBP M3 Pro (work)
{ secrets, ... }:

{
  system.primaryUser = secrets.username;
  system.stateVersion = 7;
  environment.darwinConfig = "/Users/${secrets.username}/Repos/personal/dotfiles/hosts/darwin/vortex.nix";

  host.dotfilesPath = "/Users/${secrets.username}/Repos/personal/dotfiles";

  modules.base.enable = true;
  modules.determinate.enable = true;
  modules.home-manager.enable = true;

  modules.homebrew = {
    enable = true;

    brews = [
        "duti"
        "node"
        "rsync"
        "screen"
        "tree-sitter"
        "tree-sitter-cli"
    ];

    casks = [
        "1password"
        "1password-cli"
        "adobe-creative-cloud"
        "github"
        "grammarly-desktop"
        "librewolf"
        "microsoft-office"
        "microsoft-teams"
        "miniconda"
        "obsidian"
        "wezterm"
        "windows-app"
        "zoom"
    ];

    masApps = {
    };
  };

  system.activationScripts.calendarDelegateReminder.text = ''
    echo ""
    echo "REMINDER: Calendar delegate accounts must be added manually."
    echo "  Calendar → Settings → Accounts → <your Exchange account> → Delegation → +"
    echo ""
    echo "  Delegate accounts:"
    ${builtins.concatStringsSep "\n" (map (a: "  echo \"    ${a}\"") secrets.calendar.delegateAccounts)}
    echo ""
  '';

  system.activationScripts.setDefaultTerminal.text = ''
    if command -v duti &> /dev/null && [ -d "/Applications/WezTerm.app" ]; then
      duti -s com.github.wez.wezterm public.shell-script all
      duti -s com.github.wez.wezterm x-scheme-handler/ssh all
    fi
  '';
}
