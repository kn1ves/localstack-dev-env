{
  description = "LocalStack Development Environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            python311
            python311Packages.pip
            docker
            nodejs_20
            yarn
            jdk17
            gcc
            gcc.cc
          ];

          shellHook = ''
            # Set JAVA_HOME for Java-based tools
            export JAVA_HOME=${pkgs.jdk17}/lib/openjdk

            # Optional: Suppress DNS binding permission errors
            export DNS_ADDRESS=0

            # We need this for jpype to work.
            export LD_LIBRARY_PATH=${pkgs.gcc.cc.lib}/lib:$LD_LIBRARY_PATH
            EVENT_RULE_ENGINE=java

            # Ensure we are using the correct version of terraform using tfenv
            tfenv use 0.13.7

            echo "LocalStack Development Environment is ready. ✅"
          '';
        };
      });
}

