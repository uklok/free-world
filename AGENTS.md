# Free World contributor contract

## Runtime and deployment boundaries

- Keep local-only defaults explicit. Non-local deployment must fail closed
  when its signer, RPC, or required configuration is absent.
- Read secrets from the environment or a secret mount. Never copy secrets into
  source files, generated manifests, logs, command arguments, or image layers.
- Keep contract address and ABI normalization in one shared export path.
- Persist only browser-resolvable public origins in on-chain or durable state.

## Implementation style

- Structure nontrivial functions as initialization, fail-fast validation,
  execution/result preparation, and return.
- Separate those semantic phases with blank lines. Keep short sequences
  compact when extra spacing would not improve guided reading.
- Express required state in types and validation. Do not rely on an
  orchestrator calling nullable operations in the correct order.

## Verification and documentation

- Exercise deployment after the chain starts; a preloaded chain is not proof
  that the deployment path works.
- Verify generated deployment data before exposing it to the frontend.
- Write lasting documentation in terms of operator behavior. Keep release
  sequencing and temporary ownership commentary in issues and pull requests.
