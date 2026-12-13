{ ... }: {
  flake.nixosModules.nixcord =
    {
      pkgs,
      ...
    }:
    {

    };

  flake.homeModules.nixcord =
    {
      lib,
      pkgs,
      ...
    }:
    {
      programs.nixcord = {
        enable = true;
        equibop = {
          enable = true;
          settings = {
            discordBranch = "stable";
            enableSplashScreen = false;
            minimizeToTray = false;
            arRPC = false;
            tray = false;
          };
        };
        config = {
          plugins = {
            betterGifPicker.enable = true;
            betterMutualServers.enable = true;
            betterPollDetails.enable = true;
            biggerStreamPreview.enable = true;
            callTimer.enable = true;
            characterCounter.enable = true;
            clearUrls.enable = true;
            copyFileContents.enable = true;
            declutter = {
              enable = true;
              alwaysShowUsername = false;
              removeAudioMenus = false;
              removeClanTag = false;
              removeDisplayNameStyles = false;
              removeNameplate = false;
              removeProfileEffect = false;
              removeProfileFrame = false;
              removeQuestsAboveDms = true;
              removeShopAboveDms = true;
            };
            favoriteEmojiFirst.enable = true;
            fixCodeblockGap.enable = true;
            fixImagesQuality.enable = true;
            fixSpotifyEmbeds.enable = true;
            gifPaste.enable = true;
            greetStickerPicker.enable = true;
            imageLink.enable = true;
            messageLatency.enable = true;
            messageLinkEmbeds.enable = true;
            newGuildSettings = {
              enable = true;
              events = false;
              everyone = false;
              highlights = false;
              messages = 0;
              role = false;
            };
            noNitroUpsell.enable = true;
            relationshipNotifier.enable = true;
            stickerPaste.enable = true;
            unlockedAvatarZoom.enable = true;
            validReply.enable = true;
            validUser.enable = true;
            voiceChatDoubleClick.enable = true;
            volumeBooster.enable = true;
            webKeybinds.enable = true;
            webScreenShareFixes.enable = true;
          };
        };
      };

      wayland.windowManager.hyprland = {
        settings = {
          bind = [
            {
              _args = [
                (lib.generators.mkLuaInline "mainMod .. \" + D\"")
                (lib.generators.mkLuaInline "hl.dsp.focus({ workspace = \"name:discord\"})")
              ];
            }
            {
              _args = [
                (lib.generators.mkLuaInline "mainMod .. \" + SHIFT + D\"")
                (lib.generators.mkLuaInline "hl.dsp.window.move({ workspace = \"name:discord\"})")
              ];
            }
          ];
        };
      };
    };
}
