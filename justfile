update:
    nix flake update --commit-lock-file

lock name ref:
    nix flake lock --override-input {{name}} {{ref}}
