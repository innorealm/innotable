.PHONY: default clean fmt clippy test check build package

default: check

clean:
	cargo clean

fmt:
	cargo fmt

clippy:
	cargo clippy -- -D warnings

test:
	cargo test

check: fmt clippy test

build:
	cargo build --release

package: clean check
	cargo package
