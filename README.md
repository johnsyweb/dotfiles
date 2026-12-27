Pete's Dotfiles
===============

This is just a selection of my dotfiles. You may find some of them useful but mostly they are here for me.

Setting up
----------

[mise](https://mise.jdx.dev/) deploys everything. Its global configuration
lives in [`.config/mise/config.toml`](.config/mise/config.toml), which declares
the tools and
[packages](https://mise.jdx.dev/bootstrap/packages/index.html) (Homebrew
formulae, casks and Mac App Store apps) to install, and the
[dotfiles](https://mise.jdx.dev/dotfiles.html) to link into `~`.

On a new machine, [install mise](https://mise.jdx.dev/installing-mise.html),
then clone this repository to `~/src/dotfiles`, link `~/.config/mise` to it and
apply everything in one step:

```sh
mise bootstrap --from https://github.com/johnsyweb/dotfiles.git \
  --from-dir ~/src/dotfiles --config-dir .config/mise
```

To pull new commits and apply them later:

```sh
mise bootstrap --update
```

To preview changes to the dotfiles alone, run `mise dot apply --dry-run`.

Settings for a single machine belong in `~/.config/mise/config.local.toml`,
which Git ignores. Likewise, each machine's Git identity, signing key and
credential helpers belong in `~/.gitconfig.local`, which
[`.gitconfig`](.gitconfig) includes.

License
-------

Pete's Dotfiles by [Pete Johns](http://johnsy.com/) is licensed under a
[Creative Commons Attribution-ShareAlike 3.0 Unported License](http://creativecommons.org/licenses/by-sa/3.0/deed.en_US).
Based on a work at https://github.com/johnsyweb/dotfiles.

Thanks
------

If you find this stuff useful, please follow this repository on
[GitHub](https://github.com/johnsyweb/dotfiles). If you have something to say,
you can contact [johnsyweb](http://johnsy.com/about/) on
[Twitter](http://twitter.com/johnsyweb/) and
[GitHub](https://github.com/johnsyweb/).
