# Synapse

## Requirements ##

* [docker](https://www.docker.com/)
* [devbox](https://www.jetify.com/devbox)

## Installation ##

Devbox is a package manager by which all tooling for a project can be defined and bundle, using the [nixos](https://github.com/NixOS/nixpkgs) package manager. In this instance it installs:

* [just](https://github.com/casey/just)

When using devbox remember to either prefix commands with `devbox run` or enter the devbox shell with `devbox shell`, which will create a virtual environment in which you can use the packages that are installed, just remember to exit the virtual environment when done with `exit`.

A `justfile` defines the various build rules this project uses, please read the `justfile` to see what is available.

You can use `devbox run just build` (for example), to build the docker image locally.
