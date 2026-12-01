.PHONY: install opencode pi codex migrate repair uninstall

# install one agent's settings or all at a time (flocked):
#   make install        → all (opencode, pi, and Codex settings)
#   make opencode       → only opencode (~/.opencode + ~/.config/opencode)
#   make pi             → only pi (~/.pi)
#   make codex          → only Codex settings and selected skills (~/.codex)
install:
	./install.sh install all

opencode:
	./install.sh install opencode

pi:
	./install.sh install pi

codex:
	./install.sh install codex

migrate:
	./install.sh migrate $(filter-out $@,$(MAKECMDGOALS))

repair:
	./install.sh repair $(filter-out $@,$(MAKECMDGOALS))

uninstall:
	./install.sh uninstall $(filter-out $@,$(MAKECMDGOALS))

%:
	@:
