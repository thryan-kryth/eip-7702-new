
    'use client';

import { useReadContract, useWriteContract, useWaitForTransactionReceipt } from 'wagmi';
import { type Address } from 'viem';

    // ============================================================================
    // Contract ABIs
    // ============================================================================
    
export const BatchExecutorABI = [
  {
    "type": "function",
    "name": "execute",
    "inputs": [
      {
        "name": "to",
        "type": "address"
      },
      {
        "name": "value",
        "type": "uint256"
      },
      {
        "name": "data",
        "type": "bytes"
      }
    ],
    "outputs": [
      {
        "name": "result",
        "type": "bytes"
      }
    ],
    "stateMutability": "payable"
  },
  {
    "type": "function",
    "name": "executeBatch",
    "inputs": [
      {
        "name": "targets",
        "type": "address[]"
      },
      {
        "name": "values",
        "type": "uint256[]"
      },
      {
        "name": "calldatas",
        "type": "bytes[]"
      }
    ],
    "outputs": [
      {
        "name": "results",
        "type": "bytes[]"
      }
    ],
    "stateMutability": "payable"
  }
] as const;
      

    // ============================================================================
    // Contract Hooks
    // ============================================================================
    // BatchExecutor Generic Hooks

/**
 * Read from the BatchExecutor contract
 * 
 * @example
 * const { data } = useBatchExecutorRead('functionName', [arg1, arg2], contractAddress);
 */
export function useBatchExecutorRead<T = unknown>(
  functionName: string,
  args: unknown[],
  contractAddress: Address
) {
  return useReadContract({
    address: contractAddress,
    abi: BatchExecutorABI,
    functionName,
    args,
  }) as { data: T | undefined; isLoading: boolean; error: Error | null };
}

/**
 * Write to the BatchExecutor contract
 * 
 * @example
 * const { write, isPending, isSuccess } = useBatchExecutorWrite(contractAddress);
 * write('functionName', [arg1, arg2]);
 */
export function useBatchExecutorWrite(contractAddress: Address) {
  const { writeContract, data: hash, isPending, error } = useWriteContract();
  const { isLoading: isConfirming, isSuccess } = useWaitForTransactionReceipt({ hash });

  const write = (functionName: string, args: unknown[]) => {
    writeContract({
      address: contractAddress,
      abi: BatchExecutorABI,
      functionName,
      args,
    });
  };

  return { write, hash, isPending, isConfirming, isSuccess, error };
}

    // ============================================================================
    // Utility Types
    // ============================================================================
    export type ContractAddress = Address;
  