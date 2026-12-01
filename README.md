# AgentGuard Passport

Learning-completion records for Agent ID holders on BNB Chain.

> Independent project. Not an official Binance product. Not financial advice.

## What it is

Four short lessons about using an AI-agent wallet safely. An Agent ID holder who answers a lesson correctly gets a one-time, non-transferable completion record on-chain. Completing all four marks the address as graduated, and other contracts can read that through `isGraduated(address)`. No other contract integrates it yet; this is a design capability, not an existing integration.

## Links

- Web page: https://clairelee1010.github.io/agentguard-passport/
- Contract (BNB Smart Chain, chainId 56): `0x2d792De9b057151E7dd65Bc9a95137ff4DeC1ac6`
- BscScan (source verified): https://bscscan.com/address/0x2d792De9b057151E7dd65Bc9a95137ff4DeC1ac6#code
- Agent ID contract used by the gate: `0x60B9262456dE011F7d15a54CdD8c48bAaa8B022F`

## How Agent ID is used

`completeLesson` reverts unless `balanceOf(msg.sender)` on the Agent ID contract is greater than 0. The check is enforced on-chain, not in the page.

## Owner privileges

None. No owner, no admin, no upgrade, no pause, no token, no payable function, and the contract never holds or moves assets. Records are append-only and cannot be transferred.

## Safety notes

- Writing a record from an Agentic Wallet requires Developer Mode in the Binance App. The App warns that it lets the agent sign transactions for any contract, including unverified ones, and that losses are permanent. Use a small balance and turn it off when finished.
- The page never asks for private keys, seed phrases, API secrets or pairing codes, and does not support QR login to Agentic Wallet.
- The preview-then-confirm flow is the user's responsibility: check the contract address and that `value` is 0 before confirming.
- Quiz answer hashes are public and the answer space is small. The quiz proves completion only, not proficiency, and is not a security mechanism.
- No promise of returns. Crypto assets are volatile and may lose value.

## Status

| Item | Status |
|---|---|
| Contract deployed on BNB Smart Chain | Done |
| Source verified on BscScan | Done |
| Agent ID gate read test (`isEligible` returns true for an Agentic Wallet) | Done |
| First `completeLesson` written from an Agentic Wallet via `baw contract-call` | Not yet tested |
| Agent skill (preview, confirm, execute) | Not yet published |

Last updated: 2026-12-01
