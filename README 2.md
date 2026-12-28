# Fortichain Verifier

Checks a certificate's SHA-256 fingerprint against an on-chain registry. Files stay off-chain.

**Status:** early prototype, Sepolia testnet only, not audited.

## Try it
1. Open `Credentials.sol` in Remix, compile, and deploy to Sepolia.
2. Call `setInstitution(yourAddress, true)`.
3. Get your file's SHA-256, add `0x` in front, and call `issue(hash)`.
4. Open `index.html`, paste the contract address, and choose the same file.
