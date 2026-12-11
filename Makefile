.PHONY: validate zip lint clean

validate:
	./scripts/validate.sh

zip:
	./scripts/build-zip.sh

lint:
	shellcheck install.sh scripts/*.sh

clean:
	rm -rf dist
