.PHONY: credo check-format test
default: compile credo check-format test
compile:
	mix compile --warnings-as-errors
credo:
	mix credo
check-format:
	mix format --check-formatted
test:
	MIX_ENV=test mix compile --warnings-as-errors
	mix test --warnings-as-errors
