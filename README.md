# igcoin

SIP-010 compatible fungible token contract for the **IGCoin** asset on the Stacks blockchain, managed with [Clarinet](https://github.com/hirosystems/clarinet).

## Project structure

- `Clarinet.toml` – Clarinet project configuration
- `contracts/igcoin.clar` – IGCoin SIP-010 fungible token smart contract
- `LICENSE` – Project license

## Prerequisites

- [Stacks](https://www.stacks.co/) development environment basics
- [Clarinet](https://docs.hiro.so/clarinet) CLI (already configured for this project)

Verify Clarinet is available:

```bash path=null start=null
clarinet --version
```

## Contract overview

The `igcoin` contract implements a SIP-010 fungible token with the following properties:

- **Name**: `IGCoin`
- **Symbol**: `IGC`
- **Decimals**: `6`
- **Token type**: fungible token defined via `define-fungible-token igcoin`

### SIP-010 interface

The contract exposes a standard SIP-010 interface:

- `get-name` – returns token name
- `get-symbol` – returns token symbol
- `get-decimals` – returns token decimals
- `get-balance` – returns the balance for a given principal
- `get-total-supply` – returns the total token supply
- `transfer` – transfers tokens between principals

### Administrative functions

Restricted to the contract owner (`contract-owner`):

- `mint` – mint new tokens to a recipient and increase total supply
- `burn` – burn tokens from a principal and decrease total supply

### Error codes

- `ERR-NOT-AUTHORIZED` (100) – caller is not allowed to perform the operation
- `ERR-INSUFFICIENT-BALANCE` (101) – attempted to burn more tokens than available

## Getting started

From the project root (`/home/anthony/Documents/GitHub/igcoin`):

```bash path=null start=null
# Check project layout
ls

# Inspect Clarinet configuration
cat Clarinet.toml

# Inspect the main contract
cat contracts/igcoin.clar
```

## Running checks

Use Clarinet to statically analyze the contract and configuration:

```bash path=null start=null
clarinet check
```

If everything is set up correctly, you should see output indicating that the contracts compiled and checks passed.

## Testing and development

You can extend this project with tests using Clarinet's TypeScript testing setup:

1. Initialize a `package.json` with Clarinet test dependencies (if not present).
2. Add test files under the `tests/` directory (e.g. `tests/igcoin_test.ts`).
3. Run tests with:

```bash path=null start=null
clarinet test
```

(Testing scaffolding is not yet added here, but the project is ready for it.)

## Deployment notes

- Update any network-specific configuration files under `settings/` if you add them (e.g. `Devnet.toml`, `Testnet.toml`, `Mainnet.toml`).
- When deploying, ensure the contract principal and symbol do not collide with existing deployed contracts.

## License

See `LICENSE` for licensing information.
