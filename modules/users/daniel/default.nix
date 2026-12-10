{ den, inputs, ... }:

{
  flake-file.inputs = {
    agenix.url = "github:ryantm/agenix";
  };

  den.aspects.daniel = {
    meta = {
      fullname = "Daniel Kempkens";
      email = "daniel@kempkens.io";

      sshKeys = {
        DanielsPhone = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAjYhN3669qgrcRatx1zWM+fTeC7sNweH4Casy0++syoYqLWdXZgQSzneMCgF7c1NO5nfbhqRLkz+i/uysy9qg6SxRK+ovHt799OI/a2ZuM3HiRACABZbXopn+Oe3+fbkOl48hGaqnTQp6jIvg67kdwi7qZ8+hl2IWCW82dHLx/dxJs278d7TcRGcVCMBhaNJ5EXVL8umaabB3yIFRjBxK1oaat1kXd0RJVW3N+DFOQp2oUrXLH/2BzwKv0+sR//rnFiLj3A10HmQAIKYF4yZnXak5H/an7JAFP3cPahECNujpovN2caTrXT7F+/pdh8k36gGG+5embVePhiHPiLzQoTKRG7ck3rZvvep6h0fhxaa66IcKA9gRAoiuv4Pv187LjrvQmyMAWESaNZPaAvBTJejgLF7bYwidIrF0U3sSnJyY68fkKXOBsrrRVmXCFcksoVrecL7X9Mq4MhJ1iFdao7RPGjj9+VDhyV2py6gdEj9biJmI2nL4lbLVrLOY+OFXqWEW2ltt+OxI3lKvAHLgOj4HWbsu7L6X1YqxZoiw+LbY+uSNvE6gnmmAd6zzwepEEVSrjtsSiO9TahGp1LnxeYhdCK/hqFzXDj+YMU50O0pvpgJzdoNxEie5BUnLmsC8teFKvpcbo4LprNEm2hLJJ0w/wTiVwxUscWGeOKjeQs6VYfSysGKocYAsUG79bcYO2uG42Y+5ueq0Hp+mHVOlKXJe+lJSgrxuFSbPnuVqhZ/ZDNVS/90F90pfo4wmDO8G9tUVIs5JiirFA9HYBkFo8xuhsI9j139CB96BN6HVaYwF9Eys6ZC3g6SlrdTg6FGjSKHfYH0K5cfPe+Xbjsq2S/+9HqlIUC4S8Hp4i3BD3PxKRMPJhikCCbt7ORgQDwvqUTEUD9G5VZFORh2S1npwXaJCLriDFVsvGEavVTJo3xsgv0dX1BCyDv1MZzFgPQNefPXlYVcDiPk658bkWDhNUpI4It3DYTwPy5RJ8EBA+ialg1LMdm+ytDnaQ6Mpx8MNmS/UAIoYtZRkpjTB4/unWICNPMm8/QLafizBODAB/6+sSI2hQbt1E7saakdbE1GzlJXiwDAiFV4FJl1EgeiBbXHTzfAuxCri2p2NWZKXeXGuOwvpCAC5JN5XHQBhikl3foMOEEE6d8vuGkVmMrY+Y3pCV6syYz/0zbGeUXB4e55xGqDNpBmHGbYhFSLkYDUqug+hcF3JMpB+gshwe8MifthNE3GYuopSJVqLGkSg3DVUd0L52IBRImV22PtrzslkRPKug9w1KLRvhoz2Rb3mvWBrmi3pJ0WSci7WiZaRZKSh7MMY5YFnGemo+KE4Gc8EfZrQPK8hb6HH+4suHtw1Hs1CFfOQalkyXv7PMblcc+F0clEcegW84z6to8InuyTkp8fo7EIsA8Bkd4RZ+QK8bQm+CRkCFrHrSUZ2/qpwLTKvg6kw6zvLvEvAnHkUQTkl0wg8RM8JVFLI1jwf2Jp++aRB+X5ZNSZE6ZphPkbpHEeFyXlXLvq93QMudSYIp1F1xtmXcCWL1Q6ZUlAMxXi/8YbAaNxp9NJ6V2olWdWBZZhYnUxdtM3KIIuNcELSXglQSV7oobb01obbjXwsTgf00hPrlyt6ROGW84B5B6gaY9H86Pr6djgIovDa8rKiOWr2O1NxB6kYSORcj3NGqxer8BS0S8RFU0xiXl5IdTct54YxufYJao9d+JlEYKwvZY6IDa/rvXGYc9t+yJdEht7IwuqqtyUpjyuOh5NFJHw9mgHYtOOoASaHelax2P94vtYT";

        GitHub = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJFK1Jyr4jiHn8o/NN5rJMe21uRJ+6EnWtVyV5xogf14";

        GitLab = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCjYM7ZqxRUp+gmqH37/y5FAT1ewZZyP+SrCYHVNGSS5nHzmgSAneocTl/H5/WiMUFtxy54VbdtOCtCe2my4nmvQfODD0Eepfo9V8S3tZOFzVpyH6S/mve/VgFfuQT2T8Cq85FQkdikD/mJztikbXPgx5frdq856ze4UXeZFyqaGyPxfN2x5iC5qKAoXJ6tuSn2MdhyqpVg0S8CKvWkaQJmcXIVR6VRGL6VssXJQh0ZGVYEEhJZ6rErpgbfiuXiQVw3x6DWzg9OuO/mUo+ot3y35YmrtV0Ad03SULp72cRoks7htiHzRIZPYsle1C4XL73MhNFR+rJTpd5RSz9qAMoPIYvNclEKmnRkuVk9npl9fLvazQQtwzD6V4W87UQJ/mpShT587cH0yjQFZYO1h2w5b1o23iGUbGwcse6MqSPiXb37z+Ua2itJM0d8Za7hxS8mFmbsg1lGK0/KyzkzRlajEtVA/ky33nknSbRuq6G5We0Fz8MwMYKIvb3Ib4QELJrh2zaUrqI7nUZEx16YbzmtAuhR0komeqER4n0rNKoLUNvNwFV6i8AqSeK4xJiQdNAIRBTGws5HkPJrlDodgmQJWpGGMUo8b8DGUL9yg/Jj+fZxjrXsdwgwnV3OW5s2WZmoKRM0Fp7Yz0S/a9qBjLTRUeJtEDVCmwfQFoTDghRxVw==";

        Hetzner = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDTRKrX0wVWoauI+dSfFpKIr7qwh8imrp1OVlxWyCuFssZI2o6chmRBZq4EbOkVvfdgdOGJ4hTSwQOTwusZVrZHwxtinusX5c2M3HMrhMvLFAYh2vKrvP5UZBTA/7laenSM6uLGxrM2CNc+G8ryAyY7dLoU2xaXiqgcfC6MaU/leTMTXWH5fHvqUk2pxI4ihObTGiDE5kvvFbv3AhFFtcMmkzdHN1vlVp8olKG0lYOLM9O3PpVGJtiOTA2Z9YuTC44iH984HPmk3KkJsK/PZFI1d4K7oW7298w44pszElGwjIW0GyB7X4qo6yOxsq1OsL/c7T9VHWVw3na2QvAJODBNM8rYGMACo8oSEThRsi1hhXPe7MhLPqwhn3OHbbofupbqk7WpKVaMLrO7793DgNatPNhGgbz9WtVCC65YPY3De3sowsh4M4u0HC5lRg0IgjBMgUjMAHWqcxytYRUKPRrdKbcaoOoMquMnja+bcLfHxVOkcLMgEfzPtjxgZCvenUsy0Q73dwxAtJx73xscMZUWb/LbkLWoOzAh3jjyjIeZeT8ZyIOhfcgoxLFE4Ik7eIiszEg0xQ7jXzR+K3RL+2O93RvNTvc5WaDVypiL6Zics30EZAYMYtBoY69a1PxeJ42sLp3O35QNFbwfN4cnsx9YXgvUmTcwCijU/LbvNAgl2Q==";

        LAN = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDrF80S1XX9KDHxJpm3gJsYQOCPAcrkOHK3rWrNGTegWB9wcjYQyKcuFyA+E2o3czx+lCDbDMjJOTS8L7RNBShEKxFDENqfNSpPrpCzw0MX5qhzF0CYhgMjgnPZK3qjdR+5424y3rK90mrOxWHuRtTM+Lm0GQUaOr/HMDq69JLNlPdI+Ww2hHx1PyzS30zKaHnFFRdEcdsQAY2dhEoh6J06XD8q8yRb2aNsDzDcXzNlkZl1K6FE0qqEsuLSF0cYJuXZh3anE3+AzL7NSj/nL33WInEEjmbib46K8lPXzG0P3LDcx/roPslgr0IAxFHOoCb32CO/mN6raaPBrb+eHwBCaE2nLDIaxPXRQO/gxYW7Qk1Q7AkuH/ytdNreE/4QfsUjCXQd4gWLYTh+WVIJDMC7sX+xsCAGQzGe3UVXkUp//6Ye9BA3fquhpSl8He/0MZqj051q53eEuwnA6OnIjmVFtz/4X3lMUwLxBs9yzn+LDmFUMB6Q6RcmzwQz5+ErwVLPm+/Jbzbwpp6JdyTwDjEd7BMPz0Xm2/41XAsUTYY7H8OnFDjQSzIQiSLCQU5tQeCP09zuyx1Dv2nPr08RW1wT4Jpquk9tut4smEsyLDrFA7ijRsS+1TYx9cDEXujheCxqLmuNZhBLEiscBChZMxcyzBG1Yktm/kepKAWEvWqz7w==";
      };

      git = {
        private = {
          email = "daniel+git@kempkens.io";
          signingKey = "~/.ssh/GitHub.pub";
        };

        work = {
          email = "d.kempkens@nedeco.de";
          signingKey = "~/.ssh/nedeco_gitlab.pub";
        };
      };
    };

    nixos =
      { pkgs, config, ... }:
      let
        cfg = den.aspects.${config.networking.hostName}.meta;

        inherit (den.aspects.${cfg.primaryUser}.meta) sshKeys;
        authorizedKeys = builtins.map (keyName: "${sshKeys.${keyName}}") cfg.ssh.authorizedKeys;

        uid = (cfg.primaryUid or null);
        gid = (cfg.primaryGid or null);
      in
      {
        imports = [ inputs.agenix.nixosModules.default ];

        age.secrets = {
          users-daniel-password = {
            file = ../../../agenix/users/daniel/password.age;
          };
        };

        users = {
          groups.daniel = {
            inherit gid;
          };

          users.daniel = {
            inherit uid;
            hashedPasswordFile = config.age.secrets.users-daniel-password.path;
            isNormalUser = true;
            home = "/home/daniel";
            description = "Daniel";
            extraGroups = [ "wheel" ];
            shell = pkgs.zsh;
            openssh.authorizedKeys.keys = authorizedKeys;
          };
        };
      };
  };
}
