.PHONY: validate fmt

SERVICES := aicore adscenter recommendations siterank

validate:
	@bash scripts/validate.sh

fmt:
	@for service in $(SERVICES); do \
		(cd services/$$service && gofmt -w $$(find . -name '*.go' -type f)); \
	done
