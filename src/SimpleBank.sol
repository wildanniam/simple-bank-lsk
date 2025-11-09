// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/**
 * @title SimpleBank
 * @author Ethereum Jakarta
 * @notice Bank sederhana untuk deposit, withdraw, dan transfer ETH
 * @dev Demo contract untuk Kelas Rutin Batch IV
 */
contract SimpleBank {
    // State variables
    mapping(address => uint256) public balances;

    // Constructor
    constructor() {
        // Empty constructor - no initialization needed
    }
}