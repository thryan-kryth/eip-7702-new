// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/**
 * @title BatchExecutor
 * @notice EIP-7702 delegate contract for smart EOA functionality
 * @dev This contract is designed to be used with EIP-7702 SetCode transactions
 * @custom:generated-by Cradle
 */
contract BatchExecutor {
    /// @notice Thrown when a call fails
    error CallFailed(uint256 index, bytes returnData);
    
    /// @notice Thrown when arrays have mismatched lengths
    error ArrayLengthMismatch();
    
    
    
    /// @notice Emitted when a call is executed
    event Executed(address indexed to, uint256 value, bytes data, bytes result);
    
    
    /// @notice Emitted when a batch is executed
    event BatchExecuted(uint256 indexed count);
    

    /**
     * @notice Execute a single call
     * @param to Target address
     * @param value ETH value to send
     * @param data Calldata
     * @return result The return data from the call
     */
    function execute(
        address to,
        uint256 value,
        bytes calldata data
    ) external payable returns (bytes memory result) {
        bool success;
        (success, result) = to.call{value: value}(data);
        
        if (!success) {
            revert CallFailed(0, result);
        }
        
        emit Executed(to, value, data, result);
    }

    
    /**
     * @notice Execute multiple calls atomically
     * @param targets Array of target addresses
     * @param values Array of ETH values
     * @param calldatas Array of calldata
     * @return results Array of return data
     */
    function executeBatch(
        address[] calldata targets,
        uint256[] calldata values,
        bytes[] calldata calldatas
    ) external payable returns (bytes[] memory results) {
        uint256 length = targets.length;
        
        if (length != values.length || length != calldatas.length) {
            revert ArrayLengthMismatch();
        }
        
        results = new bytes[](length);
        
        for (uint256 i = 0; i < length; i++) {
            bool success;
            (success, results[i]) = targets[i].call{value: values[i]}(calldatas[i]);
            
            if (!success) {
                revert CallFailed(i, results[i]);
            }
        }
        
        emit BatchExecuted(length);
    }
    

    

    
    /**
     * @notice Execute a call with gas sponsored by another account
     * @dev The sponsor must have pre-approved this delegate
     * @param to Target address
     * @param value ETH value to send
     * @param data Calldata
     * @param sponsor Address paying for gas (unused in EIP-7702 context, for interface compatibility)
     * @return result The return data from the call
     */
    function executeSponsored(
        address to,
        uint256 value,
        bytes calldata data,
        address sponsor
    ) external payable returns (bytes memory result) {
        // In EIP-7702 context, sponsorship is handled at the transaction level
        // This function provides a compatible interface
        return this.execute(to, value, data);
    }
    

    /// @notice Allow receiving ETH
    receive() external payable {}
}