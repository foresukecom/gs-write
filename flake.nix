{
  description = "gs-write の開発環境";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            # Go ツールチェーン（go.mod の go 1.24 以上を満たす最新版）
            go
            # エディタ・開発ツール（DevContainer で go install していたもの）
            gopls
            gotools # goimports
            delve
            go-tools # staticcheck
            golangci-lint
            cobra-cli
            git
          ];
        };
      });
    };
}
