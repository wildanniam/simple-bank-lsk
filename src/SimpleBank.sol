// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/**
 * @title SimpleBank
 * @author Ethereum Jakarta
 * @notice Bank sederhana untuk deposit, withdraw, dan transfer ETH
 * @dev Demo contract untuk Kelas Rutin Batch IV - Foundry Workshop
 */
contract SimpleBank {
    // ============ Custom Errors ============

    error InsufficientBalance(uint256 requested, uint256 available);
    error ZeroAmount();
    error TransferFailed();

    // ============ State Variables ============

    /// @notice Mapping untuk track balance setiap user
    mapping(address => uint256) public balances;

    // ============ Events ============

    /// @notice Event di-emit ketika user deposit
    event Deposited(address indexed user, uint256 amount);

    /// @notice Event di-emit ketika user withdraw
    event Withdrawn(address indexed user, uint256 amount);

    /// @notice Event di-emit ketika user transfer ke user lain
    event Transferred(address indexed from, address indexed to, uint256 amount);

    // ============ Functions ============

    /**
     * @notice Deposit ETH ke bank
     * @dev msg.value akan masuk ke balance user
     */
    function deposit() public payable {
        if (msg.value == 0) revert ZeroAmount();

        balances[msg.sender] += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    /**
     * @notice Withdraw ETH dari bank
     * @param amount Jumlah ETH yang ingin ditarik
     */
    function withdraw(uint256 amount) public {
        if (amount == 0) revert ZeroAmount();

        uint256 currentBalance = balances[msg.sender];
        if (currentBalance < amount) {
            revert InsufficientBalance(amount, currentBalance);
        }

        // CEI Pattern: Update state BEFORE external call
        balances[msg.sender] -= amount;

        // Transfer ETH
        (bool success, ) = msg.sender.call{value: amount}("");
        if (!success) revert TransferFailed();

        emit Withdrawn(msg.sender, amount);
    }

    /**
     * @notice Transfer ETH ke user lain (internal transfer)
     * @param to Address tujuan
     * @param amount Jumlah ETH yang akan ditransfer
     */
    function transfer(address to, uint256 amount) public {
        if (amount == 0) revert ZeroAmount();

        uint256 currentBalance = balances[msg.sender];
        if (currentBalance < amount) {
            revert InsufficientBalance(amount, currentBalance);
        }

        // Update balances
        balances[msg.sender] -= amount;
        balances[to] += amount;

        emit Transferred(msg.sender, to, amount);
    }

    /**
     * @notice Get balance dari address tertentu
     * @param account Address yang ingin dicek
     * @return Balance dari account tersebut
     */
    function getBalance(address account) public view returns (uint256) {
        return balances[account];
    }

    /**
     * @notice Get total ETH yang ada di contract
     * @return Total ETH di contract
     */
    function getTotalDeposits() public view returns (uint256) {
        return address(this).balance;
    }
}