{ lib, ... }:
{
  options.user = lib.mkOption {
    type = lib.types.str;
    default = "sagyo";
  };
}
