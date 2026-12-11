alias l := lint
alias t := test
alias c := check
alias b := build
alias fn := format-nix

# keep the npm cache inside the project (see .gitignore)
export npm_config_cache := ".npm-cache"

default:
    just --list

# install dependencies from package-lock.json
install:
    npm ci

# format the Nix code
fmt:
    nixfmt ./*.nix

# fail on TypeScript errors
lint:
    npm run typecheck

# run the test suite
test:
    npm test

# check types and run the tests
check: lint test

# build the ESM/CJS bundles and the type declarations
build:
    npm run build

# format the Nix code
format-nix:
    nixfmt ./*.nix
