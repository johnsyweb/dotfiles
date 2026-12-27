Pete's Dotfiles
===============

My macOS shell, editor and Git configuration, deployed with
[mise](https://mise.jdx.dev/).

This is just a selection of my dotfiles. You may find some of them useful but
mostly they are here for me. One command turns a new Mac into a familiar one:
it installs the tools and apps I use and links these files into `~`.

Getting started
---------------

[Install mise](https://mise.jdx.dev/installing-mise.html), then clone this
repository to `~/src/dotfiles`, link `~/.config/mise` to it and apply
everything in one step:

```sh
mise bootstrap --from https://github.com/johnsyweb/dotfiles.git \
  --from-dir ~/src/dotfiles --config-dir .config/mise
```

Help
----

Raise an [issue](https://github.com/johnsyweb/dotfiles/issues) or
[get in touch](https://www.johnsy.com/contact/).

Maintainers
-----------

[Pete Johns](https://www.johnsy.com/) ([@johnsyweb](https://github.com/johnsyweb)).

Development status
------------------

Maintained: I use these every day and change them as my tools change.

Local development
-----------------

mise's global configuration lives in
[`.config/mise/config.toml`](.config/mise/config.toml), which declares the
tools and [packages](https://mise.jdx.dev/bootstrap/packages/index.html)
(Homebrew formulae, casks and Mac App Store apps) to install, the repositories
to clone (oh-my-zsh and Vim plug-ins) and the
[dotfiles](https://mise.jdx.dev/dotfiles.html) to link into `~`.

To pull new commits and apply them:

```sh
mise bootstrap --update
```

To preview changes to the dotfiles alone, run `mise dot apply --dry-run`.

Settings for a single machine belong in `~/.config/mise/config.local.toml`,
which Git ignores. Likewise, each machine's Git identity, signing key and
credential helpers belong in `~/.gitconfig.local`, which
[`.gitconfig`](.gitconfig) includes.

Contributing
------------

Commit messages follow [Conventional
Commits](https://www.conventionalcommits.org/en/v1.0.0/) and every commit is
signed.

License
-------

Pete's Dotfiles by [Pete Johns](https://www.johnsy.com/) is licensed under a
[Creative Commons Attribution-ShareAlike 4.0 International
License](https://creativecommons.org/licenses/by-sa/4.0/). See
[`LICENSE`](LICENSE) for the full text.
