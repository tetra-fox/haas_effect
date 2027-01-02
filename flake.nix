{
  description = "haas_effect, a haas effect plugin";

  inputs.devkit.url = "github:tetra-fox/devkit";

  outputs = {devkit, ...}: {
    devShells = devkit.lib.eachSystem devkit.lib.linux (pkgs: {
      default = pkgs.mkShell {
        packages = [
          (devkit.lib.toolchain pkgs ./rust-toolchain.toml)
          pkgs.just
        ];
      };
    });

    formatter = devkit.formatter;
  };
}
