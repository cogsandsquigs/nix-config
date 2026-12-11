{
    flake.modules.homeManager."apps/video" = { pkgs, ... }: {
        home.packages = with pkgs; [
            yt-dlp
            vlc
        ];
    };
}
