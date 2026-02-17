{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs}:
    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;
      pkgs = import nixpkgs { inherit system; };
      python = pkgs.python313;
      deps = with pkgs; [
        python313Packages.jsbeautifier
      ];
      linkfinderPkg = python.pkgs.buildPythonApplication {
        pname = "linkfinder.py";
        version = "1.0.0";
        src = pkgs.fetchFromGitHub {
          owner = "GerbenJavado";
          repo = "linkfinder";
          rev = "1debac5dace4724fd6187c06f133578dae51c86f";
          sha256 = "sha256-B1mP2twGjuQC09GZodBl/8R2JhUKkU0q3ZQkPSXZbNI=" ;
        };
        propagatedBuildInputs = deps;
        doCheck = false;
        pyproject = false;
        build-system = [ python.pkgs.setuptools ];
        nativeBuildInputs = deps;
        postInstall = ''
          mkdir -p $out/bin
          cp -r ./* $out/bin
          '';
      };
    in
    {
      packages.${system}.default = linkfinderPkg;

    };
}


