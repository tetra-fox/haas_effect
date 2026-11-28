{
  description = "haas_effect, a haas effect plugin";

  inputs.ci.url = "github:tetra-fox/ci";

  outputs = {ci, ...}: {
    devShells = ci.lib.eachSystem ci.lib.linux (pkgs: {
      default = pkgs.mkShell {
        packages = [
          (ci.lib.toolchain pkgs ./rust-toolchain.toml)
          pkgs.just
        ];
      };
    });

    formatter = ci.formatter;
  };
}
