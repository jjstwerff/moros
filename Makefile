.PHONY: serve stop creator upload tests lib-test lib-test-native html-check

SHELL := /bin/bash
.SHELLFLAGS := -o pipefail -c

PORT ?= 8000
PY ?= python3
LOFT ?= loft
BUILD_DIR ?= target/loft

# The loft packages under lib/, in dependency order.
LIB_PACKAGES = moros_map moros_editor moros_render moros_sim moros_ui

serve:
	$(PY) -m http.server $(PORT) --directory html &
stop:
	killall $(PY)
creator:
	firefox http://localhost:8000/character-creator.html
upload:
	rm data/pages.zip
	cd html ; zip -9 ../data/pages.zip *
tests:
	npm test

# Every loft package's own test suite on the interpreter, warnings denied.
lib-test:
	@for p in $(LIB_PACKAGES); do \
		printf '\n=== %s (--interpret) ===\n' "$$p"; \
		( cd lib/$$p && LOFT_DENY_WARNINGS=1 $(LOFT) test --interpret ) \
			|| { echo "FAILED: $$p"; exit 1; }; \
	done

# Every loft package's own test suite on the C backend (--native), warnings denied.
lib-test-native:
	@for p in $(LIB_PACKAGES); do \
		printf '\n=== %s (--native) ===\n' "$$p"; \
		( cd lib/$$p && LOFT_DENY_WARNINGS=1 $(LOFT) test --native ) \
			|| { echo "FAILED: $$p"; exit 1; }; \
	done

# Browser (--html) procedural swatch thumbnail + 3-D scene build check (loft#950).
html-check:
	@mkdir -p $(BUILD_DIR)
	cd lib/moros_render && LOFT_DENY_WARNINGS=1 $(LOFT) --html $(abspath $(BUILD_DIR)/swatch_thumbs.html) examples/swatch_thumbs.loft
