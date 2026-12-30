PACK ?= full-steam-ahead
PAKKU_VERSION := 1.6.0
JAR := tools/pakku.jar
PACK_DIR = $(firstword $(wildcard modded/$(PACK) vanilla/$(PACK)))
RUN = cd $(PACK_DIR) && java -jar ../../$(JAR)

ifneq ($(wildcard .env),)
include .env
export CURSEFORGE_API_KEY
endif

.PHONY: add rm update status ls fetch export pakku

add rm update: $(JAR)
	$(RUN) $@ $(MOD)

status ls fetch export: $(JAR)
	$(RUN) $@

-include $(PACK_DIR)/pack.mk

.PHONY: $(GLOBAL_PACKS)

export: $(GLOBAL_PACKS)

$(GLOBAL_PACKS):
	git -C "$(PACK_DIR)/global_packs/$@" cat-file -e HEAD:pack.mcmeta
	git -C "$(PACK_DIR)/global_packs/$@" archive --format=zip --output="../$@.zip" HEAD

pakku: $(JAR)
	$(RUN) $(CMD)

$(JAR):
	curl -fL --create-dirs -o $@ https://github.com/juraj-hrivnak/Pakku/releases/download/v$(PAKKU_VERSION)/pakku.jar
