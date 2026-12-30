{
  den.aspects.personal-websites = {
    nixos =
      { pkgs, ... }:
      let
        kempkens-io = pkgs.stdenvNoCC.mkDerivation {
          pname = "website-kempkens-io";
          version = "2026-12-30";

          src = pkgs.fetchFromGitea {
            domain = "git.kempkens.io";
            owner = "daniel";
            repo = "kempkens.io";
            rev = "3aaeac407f6ca7bc52807eb80713ce6921d7930f";
            hash = "sha256-PRzk52/wP4fXlv4wT+t5lPerHaHD1Li51pDxR7rEfaw=";
            fetchSubmodules = true;
          };

          nativeBuildInputs = with pkgs; [
            brotli
            dart-sass
            hugo
          ];

          installPhase = ''
            mkdir $out

            hugo

            find public -type f -regextype posix-extended -iregex '.*\.(css|js|json|html|txt|woff|woff2|xml)' \
              -exec gzip --best --keep {} ';'
            find public -type f -regextype posix-extended -iregex '.*\.(css|js|json|html|txt|woff|woff2|xml)' \
              -exec brotli --best --keep {} ';'

            mv public $out/
          '';
        };

        blog-kempkens-io = pkgs.stdenvNoCC.mkDerivation {
          pname = "website-blog-kempkens-io";
          version = "2026-12-30";

          src = pkgs.fetchFromGitea {
            domain = "git.kempkens.io";
            owner = "daniel";
            repo = "blog.kempkens.io";
            rev = "2a38400404704eb64e36ae64306cbcc8302b2bfa";
            hash = "sha256-cVvPS+tQwYLkn0rSBMbD63fFzluiBc7eBRwtltlBe2E=";
            fetchSubmodules = true;
          };

          nativeBuildInputs = with pkgs; [
            brotli
            hugo
          ];

          installPhase = ''
            mkdir $out

            hugo

            find public -type f -regextype posix-extended -iregex '.*\.(css|js|json|html|txt|woff|woff2|xml)' \
              -exec gzip --best --keep {} ';'
            find public -type f -regextype posix-extended -iregex '.*\.(css|js|json|html|txt|woff|woff2|xml)' \
              -exec brotli --best --keep {} ';'

            mv public $out/
          '';
        };

        docs-nifoc-pw = pkgs.stdenvNoCC.mkDerivation {
          pname = "website-docs-nifoc-pw";
          version = "2021-08-30";

          src = pkgs.fetchFromGitHub {
            owner = "nifoc";
            repo = "nifoc.pw-docs";
            rev = "24034da912e3d7fddc447734ca4c9a5951a0fa32";
            sha256 = "sha256-GwVwbLUbxpFidOU1CTHFbYs/MscHpsqiYmnyvLtnYjM=";
            fetchSubmodules = false;
          };

          nativeBuildInputs = with pkgs; [ brotli ];

          installPhase = ''
            mkdir $out

            find site -type f -regextype posix-extended -iregex '.*\.(css|js|json|html|txt|woff|woff2|xml)' \
              -exec gzip --best --keep {} ';'
            find site -type f -regextype posix-extended -iregex '.*\.(css|js|json|html|txt|woff|woff2|xml)' \
              -exec brotli --best --keep {} ';'

            mv site $out/
          '';
        };
      in
      {
        services.caddy = {
          virtualHosts = {
            "kempkens.io" = {
              extraConfig = ''
                encode

                header {
                  Permissions-Policy interest-cohort=()
                  Strict-Transport-Security "max-age=31536000; includeSubDomains; preload"
                  X-Content-Type-Options nosniff
                  X-Frame-Options DENY
                  X-XSS-Protection "1; mode=block"
                  Referrer-Policy no-referrer
                  Content-Security-Policy "default-src 'none'; manifest-src https://kempkens.io; script-src 'self'; img-src 'self'; style-src 'self' 'unsafe-inline' https://cdnjs.cloudflare.com; font-src 'self'; form-action 'none'; frame-ancestors 'none'; base-uri 'self'"
                }

                redir /id https://keyoxide.org/028BCE9BABB5145AAAA1FB8410BE1D47E5ADFF92 307

                import robots-txt-ai

                handle {
                  root * ${kempkens-io}/public

                  file_server {
                    precompressed
                  }
                }
              '';
            };

            "www.kempkens.io" = {
              extraConfig = ''
                header >Strict-Transport-Security "max-age=31536000; includeSubDomains; preload"

                redir https://kempkens.io{uri} permanent
              '';
            };

            "blog.kempkens.io" = {
              extraConfig = ''
                encode

                header {
                  Permissions-Policy interest-cohort=()
                  Strict-Transport-Security "max-age=31536000; includeSubDomains; preload"
                  X-Content-Type-Options nosniff
                  X-Frame-Options DENY
                  X-XSS-Protection "1; mode=block"
                  Referrer-Policy no-referrer
                  Content-Security-Policy "default-src 'none'; manifest-src https://blog.kempkens.io; script-src 'self'; img-src 'self'; style-src 'self' 'unsafe-inline'; font-src 'self'; form-action 'none'; frame-ancestors 'none'; base-uri 'self'"
                }

                import robots-txt-ai

                handle {
                  root * ${blog-kempkens-io}/public

                  file_server {
                    precompressed
                  }
                }
              '';
            };

            "daniel.xxx" = {
              extraConfig = ''
                encode

                header Strict-Transport-Security "max-age=31536000; includeSubDomains"

                redir https://blog.kempkens.io{uri} permanent
              '';
            };

            "www.daniel.xxx" = {
              extraConfig = ''
                encode

                header Strict-Transport-Security "max-age=31536000; includeSubDomains"

                redir https://blog.kempkens.io{uri} permanent
              '';
            };

            "*.nifoc.pw" = {
              extraConfig = ''
                encode

                header Strict-Transport-Security "max-age=31536000; includeSubDomains"

                redir https://kempkens.io permanent
              '';
            };
          }
          // builtins.listToAttrs (
            builtins.map
              # Documentation
              (domain: {
                name = domain;
                value = {
                  extraConfig = ''
                    encode

                    header {
                      Strict-Transport-Security "max-age=31536000; includeSubDomains"
                    }

                    import robots-txt-generic

                    handle {
                      root * ${docs-nifoc-pw}/site/${domain}

                      file_server {
                        browse {
                          sort namedirfirst asc
                        }

                        precompressed
                      }
                    }
                  '';
                };
              })
              [
                "katja.nifoc.pw"
                "katja_vmstats.nifoc.pw"
                "noesis.nifoc.pw"
                "propagator.nifoc.pw"
              ]
          );
        };
      };
  };
}
