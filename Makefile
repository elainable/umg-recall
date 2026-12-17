UMG_HOME ?= $(HOME)/.local/share/unit-memory-graph
UMG_REPO = https://github.com/elainable/unit-memory-graph
SKILLS = $(HOME)/.claude/skills
BIN = $(HOME)/.local/bin
SKILL = memory-recall

all: install

install:
	@test -f $(UMG_HOME)/memory.js || git clone --depth 1 $(UMG_REPO) $(UMG_HOME)
	@mkdir -p $(SKILLS) $(BIN)
	@ln -sfn $(CURDIR)/$(SKILL) $(SKILLS)/$(SKILL)
	@ln -sfn $(CURDIR)/$(SKILL)/scripts/umg-recall $(BIN)/umg-recall
	@echo "installed $(SKILLS)/$(SKILL) and $(BIN)/umg-recall"

update:
	@git -C $(UMG_HOME) pull --ff-only

uninstall:
	@rm -f $(SKILLS)/$(SKILL) $(BIN)/umg-recall

.PHONY: all install update uninstall
