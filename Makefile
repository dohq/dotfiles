.PHONY: init install-udev

init: ## init dotfiles
	test -L ${HOME}/.tmux || rm -rf ${HOME}/.tmux
	ln -vsn ${PWD}/.tmux ${HOME}/.tmux
	mkdir -p ${HOME}/.config/tmux || ln -vs ${PWD}/.tmux.conf ${HOME}/.config/tmux/tmux.conf
	mkdir -p ${HOME}/.config/git || ln -vs ${PWD}/.gitconfig ${HOME}/.config/git/config
	ln -vs ${PWD}/.gvimrc ${HOME}/.gvimrc
	ln -vs ${PWD}/.vimrc ${HOME}/.vimrc
	ln -vs ${PWD}/.xinitrc ${HOME}/.xinitrc
	ln -vs ${PWD}/.Xresources ${HOME}/.Xresources
	ln -vs ${PWD}/.zshenv ${HOME}/.zshenv
	ln -vs ${PWD}/.zsh_plug ${HOME}/.zsh_plug
	ln -vs ${PWD}/.zshrc ${HOME}/.zshrc
	ln -vs ${PWD}/config/rofi/config ${HOME}/.config/rofi/config
	ln -vs ${PWD}/config/dunst/dunstrc ${HOME}/.config/dunst/dunstrc
	mkdir -p ${HOME}/.local/state/omarchy/current/theme
	ln -vsfn ${PWD}/config/ai-usagebar/colors.toml ${HOME}/.local/state/omarchy/current/theme/colors.toml

install-udev: ## install hwdb rules to /etc (requires sudo)
	sudo ln -vsfn $(CURDIR)/config/udev/hwdb.d/71-kensington-slimblade-pro.hwdb /etc/udev/hwdb.d/71-kensington-slimblade-pro.hwdb
	sudo systemd-hwdb update
	sudo udevadm trigger --subsystem-match=input --action=change

help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
	| sort \
	| awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

.DEFAULT_GOAL := help
