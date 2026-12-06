{ writeShellApplication }:

writeShellApplication {
  name = "md5rename";
  text = builtins.readFile ./md5rename.bash;
}
