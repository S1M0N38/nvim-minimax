# nvim-minimax

My Neovim config: [MiniMax](https://github.com/nvim-mini/MiniMax) with a couple of tweaks to sit well inside [Rex](https://www.superlogical.com/rex/docs/what-is-rex), the terminal by Superlogical.

- `colors/` — the Rex theme set ported to 'mini.hues' (pick the one matching your Rex theme).
- `plugin/05_clipboard.lua` — yank to `+` reaches the clipboard of the client you are typing on via OSC 52.

> [!TIP]
> This config lives in `NVIM_APPNAME=nvim-minimax`, so it does not shadow your regular
> `nvim`. An alias makes it easier to start:
>
> ```bash
> alias mvim="NVIM_APPNAME=nvim-minimax nvim"
> export EDITOR="env NVIM_APPNAME=nvim-minimax nvim"
> ```
>
> The `env` prefix matters: `$EDITOR` is exec'd, not run by a shell, so it needs
> `env` to set `NVIM_APPNAME` first. With it, `git commit`, `crontab -e` and the
> like open this config.
