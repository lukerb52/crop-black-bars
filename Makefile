PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
DOCDIR ?= $(PREFIX)/share/doc/crop-black-bars

.PHONY: all install uninstall check

all:

install:
	install -Dm755 crop-black-bars $(DESTDIR)$(BINDIR)/crop-black-bars
	install -Dm644 README.md $(DESTDIR)$(DOCDIR)/README.md

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/crop-black-bars
	rm -rf $(DESTDIR)$(DOCDIR)

check:
	shellcheck crop-black-bars
