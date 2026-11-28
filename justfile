default:
    @just --list

# build the VST3 and CLAP bundles into target/bundled
bundle:
    cargo xtask bundle haas_effect --release

test:
    cargo test --workspace

lint:
    cargo fmt --all --check
    cargo clippy --workspace --all-targets -- -D warnings

# the gate for every push; ci.yml runs it
ci: lint test
