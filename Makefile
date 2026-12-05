PREFIX ?= $(HOME)/.local
MODULE_DESTINATION ?= $(PREFIX)/$(moduledir)

completions=$(wildcard share/bash-completion/completions/*.bash)
generated_completions=$(subst src/,share/bash-completion/completions/,$(wildcard src/*))

moduledir=share/modulefiles
modulefile=$(moduledir)/completion-supplement-cmc


all: install-deps

install-deps: $(modulefile) $(generated_completions)

share/bash-completion/completions/%: src/%/parser.py src/%/value-functions.bash
	GENERATE_COMPLETION=1 $< >$@
	cat src/$*/value-functions.bash >>$@

install: install-deps
	@for comp in $(completions) ; do install -vD -m 644 $${comp} $(DESTDIR)$(PREFIX)/$${comp} ; done
	@install -vD -m 644 $(modulefile) $(DESTDIR)$(PREFIX)/share/modulefiles/completion-supplement-cmc

$(modulefile):$(modulefile).in
	sed 's|@PREFIX@|$(realpath $(PREFIX))|g' $< >$@
	sed -i 's|@COMPLETIONS@|$(shell echo "$(completions)" | sed 's+[^ ]*/_\([^ ]*\)\( \|$$\)+puts stderr \"- \1\" ; +g')|g' $@

install-dev: install-deps
	mkdir -p $(DESTDIR)$(PREFIX)/share/bash-completion/completions $(DESTDIR)$(PREFIX)/share/modulefiles
	@for comp in $(completions) ; do ln -snfv $(PWD)/$${comp} $(DESTDIR)$(PREFIX)/$${comp} ; done
	@ln -snf  $(PWD)/$(modulefile) $(DESTDIR)$(PREFIX)/share/modulefiles/completion-supplement-cmc

link-dot-local:
	PREFIX=$(HOME)/.local $(MAKE) install-dev

clean:
	@rm -fv $(generated_completions)
	@rm -fv $(modulefile)
