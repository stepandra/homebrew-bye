# homebrew-bye

Private Homebrew tap for Bring Your Elixir.

## Install

```bash
brew tap stepandra/bye
brew install --HEAD bring-your-elixir
brew services start bring-your-elixir
```

BYE binds to loopback by default:

- Primary API: `http://127.0.0.1:8018`
- Phoenix console: `http://127.0.0.1:8019`
- Amp listener: configured from `~/.config/bring_your_elixir/proxy.json`

## Update

```bash
brew update
brew upgrade --fetch-HEAD bring-your-elixir
brew services restart bring-your-elixir
```

## Logs

```bash
tail -f "$(brew --prefix)/var/log/bring_your_elixir/out.log"
tail -f "$(brew --prefix)/var/log/bring_your_elixir/err.log"
```

Runtime state is not stored in the Homebrew Cellar:

- `~/.config/bring_your_elixir/`
- `~/.config/amp/settings.json`
