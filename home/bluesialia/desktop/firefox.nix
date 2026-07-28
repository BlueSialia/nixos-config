{ ... }:

{
  programs.firefox = {
    enable = true;

    # Policies coexist with Firefox Sync —
    # sync handles bookmarks/passwords/extensions/history;
    # policies handle system-level defaults and privacy.
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableFirefoxAccounts = false; # keep sync enabled
      DisableFormHistory = false;
      OfferToSaveLogins = false; # Bitwarden handles this

      # Privacy & security
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };

      # Remove annoying first-run and onboarding pages
      OverrideFirstRunPage = "";
      OverridePostUpdatePage = "";
      NoDefaultBookmarks = true;

      # Search
      DefaultSearchEngineName = "DuckDuckGo";
      SearchEngines = {
        PreventInstalls = false;
      };

      # Extensions (coexists with synced extensions)
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          installation_mode = "force_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          installation_mode = "force_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
        };
      };

      # UI preferences
      UserMessaging = {
        ExtensionRecommendations = false;
        FeatureRecommendations = false;
        UrlbarInterventions = false;
        SkipOnboarding = true;
        MoreFromMozilla = false;
      };

      Preferences = {
        "browser.tabs.warnOnClose" = true;
        "browser.urlbar.suggest.quicksuggest.sponsored" = false;
        "browser.urlbar.suggest.quicksuggest.nonsponsored" = false;
        "dom.disable_open_during_load" = false;
        "media.videocontrols.picture-in-picture.video-toggle.enabled" = true;
      };
    };
  };
}
