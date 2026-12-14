# Foundry Development, Testing and Deployment

Assignment 08 | Solidity 0.8.24 | Foundry

## Objective
Build, test both success and revert, deploy to Anvil, read with Cast, then deploy to testnet.

## Project layout
- `src/Assignment.sol` — implementation
- `test/Assignment.t.sol` — local Foundry tests
- `script/Deploy.s.sol` — deployment entry point
- `setup.sh` — pinned library installation
- `.github/workflows/ci.yml` — build/test workflow

## Getting started
Install Foundry from https://getfoundry.sh/introduction/installation/ and Git. From this repository:

```bash
bash setup.sh
forge build
forge test -vvv
```

## Deploy
Start `anvil` in a separate terminal. Import a dedicated test-only signer with `cast wallet import test-deployer --interactive` (never commit keys). Set any variables documented below; use `cp .env.example .env`, edit, then `set -a; source .env; set +a`.

```bash
forge script script/Deploy.s.sol:Deploy --rpc-url http://127.0.0.1:8545 --account test-deployer --sender YOUR_SIGNER_ADDRESS --broadcast
```

Replace the RPC URL with a configured testnet URL for live testing. Fund the signer with test ETH. Do not use mainnet or real funds.

## Demonstration and design notes
1. `forge build` and `forge test -vvv`.
2. Start `anvil`; import one printed *local-only* account into a test keystore. Deploy using the command above.
3. Replace `CONTRACT` with the printed address. `cast call CONTRACT "number()(uint256)" --rpc-url http://127.0.0.1:8545`.
4. `cast send CONTRACT "increment(uint256)" 7 --rpc-url http://127.0.0.1:8545 --account test-deployer` and read again.
5. For Sepolia, set `RPC_URL`, use a funded testnet-only keystore, then run `forge script script/Deploy.s.sol:Deploy --rpc-url "$RPC_URL" --account test-deployer --sender YOUR_SIGNER_ADDRESS --broadcast`. Record actual transaction hash and contract address; never claim a deployment without proof.

## Verification status
Educational starter project. Source and tests supplied; not independently compiled or executed in the generation environment. Run the commands above and record actual output before claiming passing tests or deployed addresses. Not audited or production-ready.
