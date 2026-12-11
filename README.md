# fi-workers Homebrew Tap

Homebrew casks for [fi-workers](https://github.com/fi-workers) macOS applications.

## Moltolento

[Moltolento](https://moltolento.com/) is a light, native music player for local folders and Navidrome / OpenSubsonic, Jellyfin, and Emby servers. Requires a Mac with Apple silicon and macOS 13 (Ventura) or later.

### Install

```sh
brew install --cask fi-workers/tap/moltolento
```

### Updates

Moltolento checks for and installs signed updates itself, so the cask sets `auto_updates true` and `brew upgrade` does not overwrite the app.

### Uninstall

```sh
brew uninstall --cask moltolento
```

To also remove local library data, caches, logs, and preferences:

```sh
brew uninstall --cask --zap moltolento
```

Homebrew does not remove macOS Keychain items. If you signed in to a music server, an optional Moltolento account, or scrobbling, you can remove the remaining items in **Keychain Access** under services `app.moltolento`, `app.moltolento.account`, and `app.moltolento.scrobble`.

## License

[MIT](LICENSE)
