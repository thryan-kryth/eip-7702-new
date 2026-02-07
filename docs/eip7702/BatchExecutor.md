# BatchExecutor - EIP-7702 Delegate

# BatchExecutor

An EIP-7702 delegate contract for smart EOA functionality on Arbitrum.

## Overview

EIP-7702 allows your regular EOA (Externally Owned Account) to temporarily adopt smart contract 
functionality for a single transaction. This enables features like:

- **batch-calls**: Enabled
- **sponsored-tx**: Enabled

## How It Works

1. **Authorization**: Sign an authorization that points to this delegate contract
2. **SetCode Transaction**: Include the authorization in a type 0x04 transaction
3. **Execution**: Your EOA temporarily has the delegate's code for that transaction
4. **Cleanup**: After the transaction, your EOA returns to normal

## Security Considerations

⚠️ **Important Security Notes:**

- Always verify the delegate contract address before signing authorizations
- Never sign authorizations for contracts you haven't audited
- Be aware of phishing attacks that may try to get you to sign malicious authorizations
- Authorizations can be revoked by signing a new authorization to address(0)

## Usage

### Basic Execute

```typescript
import { useEIP7702 } from '@/hooks/useEIP7702';

const { execute, authorize } = useEIP7702();

// First authorize the delegate
await authorize();

// Then execute a call through the delegate
await execute({
  to: contractAddress,
  value: 0n,
  data: encodedCalldata,
});
```


### Batch Execution

```typescript
// Execute multiple calls atomically
await executeBatch([
  { to: token, value: 0n, data: approveCalldata },
  { to: dex, value: 0n, data: swapCalldata },
  { to: vault, value: 0n, data: depositCalldata },
]);
```



### Sponsored Transactions

```typescript
// Execute with gas paid by sponsor
await executeSponsored({
  to: contractAddress,
  value: 0n,
  data: encodedCalldata,
  sponsor: sponsorAddress,
});
```


## Building

```bash
pnpm build:delegate
```

## Testing

```bash
pnpm test:delegate
```

## Deployment

```bash
pnpm deploy:delegate
```

## References

- [EIP-7702 Specification](https://eips.ethereum.org/EIPS/eip-7702)
- [Arbitrum ArbOS 40 (Callisto) - EIP-7702 Support](https://docs.arbitrum.io)
- [Viem EIP-7702 Documentation](https://viem.sh/experimental/eip7702)
