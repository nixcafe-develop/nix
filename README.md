# Nix template

Nix flake template for Nix projects, built on [purr](https://flakehub.com/f/nixcafe/purr) and [git-hooks.nix](https://flakehub.com/f/cachix/git-hooks.nix). Part of [develop-templates](https://github.com/nixcafe/develop-templates).

## Setup

Initialize in the current directory:

```bash
nix flake init -t "github:nixcafe/develop-templates#nix" --refresh
```

Or register the template flake once under `beans`:

```bash
nix registry add beans "github:nixcafe/develop-templates"
nix flake init -t beans#nix
```

If you use [cattery-modules](https://github.com/nixcafe/cattery-modules), `beans` is already registered.

To create a new GitHub repository directly:

```bash
gh repo create my-nix-project --template nixcafe-develop/nix --clone
```

Enter the shell:

```bash
direnv allow
# or
nix develop
```

No `flake.lock` is shipped. The first Nix command generates one.

## Tools

| Tool | Role |
|------|------|
| `nixfmt` | Formats Nix files (`nix fmt`) |
| `deadnix` | Finds unused Nix bindings |
| `statix` | Lints Nix files |

All three tools are in the dev shell and enabled as git pre-commit hooks. Entering the shell installs the hooks. `deadnix` only checks and fails on dead code. Run `deadnix --edit .` to remove unused bindings.

## Layout

```text
.
├── .envrc
├── .gitignore
├── flake.nix
├── statix.toml
└── develop/
    ├── checks/
    │   └── git-hooks/
    │       └── default.nix
    └── shells/
        └── default/
            └── default.nix
```

## Customization

### Shell packages

Edit `develop/shells/default/default.nix`:

```nix
packages = with pkgs; [
  nixfmt
  deadnix
  statix
  just
];
```

Keep `shellHook` and `buildInputs` wired to `gitHooks` so pre-commit hooks stay active.

### Pre-commit hooks

Edit `develop/checks/git-hooks/default.nix`:

```nix
{ inputs, system, ... }:
inputs.git-hooks.lib.${system}.run {
  src = ../../..;

  hooks = {
    nixfmt.enable = true;
    deadnix.enable = true;
    statix.enable = true;
  };
}
```

### Linter rules

Adjust `statix.toml` at the repository root:

```toml
disabled = ["repeated_keys"]
ignore = ['.direnv']
nix_version = '2.4'
```

## Commands

```bash
nix develop        # open dev shell
nix fmt            # format Nix files
nix flake check    # run git-hooks check
statix check .     # lint Nix files
deadnix --fail .   # check for dead code
deadnix --edit .   # remove dead code
```
