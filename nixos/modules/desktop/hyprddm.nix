{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  formats,
  kdePackages,
  theme ? "astronaut",
  themeConfig ? null,
}: let
  overwriteConfig = (formats.ini {}).generate "${theme}.conf.user" themeConfig;
in
  stdenvNoCC.mkDerivation {
    pname = "hyprddm";
    version = "1.0";

    src = fetchFromGitHub {
      owner = "samuelskovbakke";
      repo = "hyprddm";
      rev = "3181f78b41b1fe831a6754b9624ef7805f409e00";
      hash = "sha256-375hceCWPaYGpYgixt2reBgls0U45pz1rMzXWG+EUbk=";
    };
    # Avoid wrapping Qt binaries
    dontWrapQtApps = true;

    # Required Qt6 libraries for SDDM >= 0.21
    propagatedBuildInputs = [
      kdePackages.qtsvg
      kdePackages.qtmultimedia
      kdePackages.qtvirtualkeyboard
    ];

    buildPhase = ''
      runHook preBuild
      echo "No build required."
      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      # Install theme to a single directory
      install -dm755 "$out/share/sddm/themes/hyprddm"
      cp -r ./* "$out/share/sddm/themes/hyprddm"

      # Copy fonts system-wide
      install -dm755 "$out/share/fonts"
      cp -r "$out/share/sddm/themes/hyprddm/Fonts/." "$out/share/fonts"

      # Point metadata.desktop at the chosen subtheme (fails if the line is missing)
      substituteInPlace "$out/share/sddm/themes/hyprddm/metadata.desktop" \
        --replace-fail "ConfigFile=Themes/astronaut.conf" "ConfigFile=Themes/${theme}.conf"

      ${lib.optionalString (lib.isAttrs themeConfig) ''
        install -dm755 "$out/share/sddm/themes/hyprddm/Themes"
        cp ${overwriteConfig} "$out/share/sddm/themes/hyprddm/Themes/${theme}.conf.user"
      ''}

      runHook postInstall
    '';

    # Propagate Qt6 libraries to user environment
    postFixup = ''
      mkdir -p $out/nix-support
      echo ${kdePackages.qtsvg} >> $out/nix-support/propagated-user-env-packages
      echo ${kdePackages.qtmultimedia} >> $out/nix-support/propagated-user-env-packages
      echo ${kdePackages.qtvirtualkeyboard} >> $out/nix-support/propagated-user-env-packages
    '';

    meta = {
      description = "Series of modern looking themes for SDDM.";
      homepage = "https://github.com/samuelskovbakke/hyprddm";
      license = lib.licenses.gpl3;
      platforms = lib.platforms.linux;
    };
  }
