{ pkgs, ... }:
{
    nixpkgs.config = {
        allowUnfree = true;
        permittedInsecurePackages = [ "ventoy-1.1.17" "ventoy-1.1.12" /*"qtwebengine-5.15.19"*/ ];
    };

    fonts.packages = with pkgs; [
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-color-emoji
        liberation_ttf
        fira-code
        fira-code-symbols
        mplus-outline-fonts.githubRelease
        dina-font
        proggyfonts
        jetbrains-mono
        nerd-fonts.jetbrains-mono
        font-awesome
    ];

    environment.systemPackages = with pkgs; [

        #CLI -> Essential
        vim
        git
        gh
        wezterm
        kitty
        fzf
        zip
        unzip
        rar
        unrar
        killall
        # inputs.nixvim.packages.${pkgs.system}.default # NixVim

        #CLI -> Pretty and shiny :D
        bat
        tree
        eza # -> better to do in programs. but couldnt yet
        fastfetch
        superfile
        dust
        yazi
        codex
        #antigravity-cli
        claude-code
        claude-monitor

        #Hyprland
        waybar
        hyprcursor
        hyprshot
        hyprpaper
        # hypridle
        rofi

        #Image stuff
        pix
        rawtherapee
        krita
        wonderdraft
        vlc
        # davinci-resolve

        #Non raw text
        # obsidian
        mcomix

        #Torrenting and stuff
        # qbittorrent
        proton-vpn

        #Nonfree entertainment
        discord
        deadlock-mod-manager

        #Virtual Machine
        quickemu
        spice

        #Hardware/Libs
        ventoy
        gparted
        fan2go
        radeontop
        btop-rocm
        amdgpu_top
        mesa
        pavucontrol
        brightnessctl
        playerctl
        distrobox

        #Other
        kdePackages.kcalc
        cava
        jetbrains-mono
        mars-mips
        # blender-hip
        pkgsRocm.blender
        # pureref
        fokus
        google-chrome

        # Gaming
        prismlauncher
    ];
}
