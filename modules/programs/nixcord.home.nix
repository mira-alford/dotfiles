{ inputs, pkgs, ... }:
{
  imports = [
    inputs.nixcord.homeModules.nixcord
  ];
  programs.nixcord = {
    enable = true;
    discord.electron = {
      enable = true;
      clientMod = "vencord";
    };

    config = {
      plugins = {
        alwaysTrust = {
          enable = true;
          file = true;
        };
        anonymiseFileNames = {
          enable = true;
          anonymiseByDefault = true;
        };
        newGuildSettings = {
          enable = true;
          messages = 1;
          everyone = false;
          role = false;
        };
        alwaysAnimate.enable = true;
        betterSettings.enable = true;
        betterUploadButton.enable = true;
        disableCallIdle.enable = true;
        favoriteEmojiFirst.enable = true;
        # favoriteGifSearch.enable = true;
        fixSpotifyEmbeds.enable = true;
        fixYoutubeEmbeds.enable = true;
        noF1.enable = true;
        noMosaic.enable = true;
        noOnboardingDelay.enable = true;
        noProfileThemes.enable = true;
        # noRPC.enable = false;
        plainFolderIcon.enable = true;
        stickerPaste.enable = true;
        voiceChatDoubleClick.enable = true;
        youtubeAdblock.enable = true;
      };
    };
  };
}
