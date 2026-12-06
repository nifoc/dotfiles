{
  den.aspects.ssh-agent = {
    homeManager = {
      services.ssh-agent = {
        enable = true;
      };
    };
  };
}
