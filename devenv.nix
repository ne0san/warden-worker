{pkgs, ...}: {
  packages = [
    pkgs.git
    pkgs.openssl
    pkgs.awscli2
    pkgs.llvmPackages.clang
    pkgs.wrangler
    (pkgs.worker-build.overrideAttrs (old: {
      buildInputs = (old.buildInputs or []) ++ [pkgs.zstd];
    }))
  ];

  languages.javascript = {
    enable = true;
    bun.enable = true;
  };

  languages.rust = {
    enable = true;
    channel = "stable";
    targets = ["wasm32-unknown-unknown"];
  };

  dotenv.enable = true;
}
