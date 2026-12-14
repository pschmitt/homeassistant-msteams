{
  lib,
  buildHomeAssistantComponent,
  browser-daemon-client,
}:
let
  manifest = lib.importJSON ../custom_components/msteams/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "msteams";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  dependencies = [
    browser-daemon-client
  ];
  ignoreVersionRequirement = [ "browser-daemon-client" ];

  meta = {
    description = "Home Assistant custom component: Microsoft Teams";
    homepage = "https://github.com/pschmitt/homeassistant-msteams";
    changelog = "https://github.com/pschmitt/homeassistant-msteams/releases";
    license = lib.licenses.gpl2Only;
    platforms = lib.platforms.linux;
  };
}
