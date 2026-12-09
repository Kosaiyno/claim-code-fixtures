// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Treasury
/// @notice Holds funds. Only the configured treasury address can withdraw.
contract Treasury {
    address public immutable treasury;

    event Deposit(address indexed from, uint256 amount);
    event Withdrawal(address indexed to, uint256 amount);

    constructor(address treasuryAddress) {
        require(treasuryAddress != address(0), "zero treasury");
        treasury = treasuryAddress;
    }

    function withdraw(address payable to, uint256 amount) external {
        require(msg.sender == treasury, "caller is not the treasury");
        require(address(this).balance >= amount, "insufficient balance");
        to.transfer(amount);
        emit Withdrawal(to, amount);
    }

    receive() external payable {
        emit Deposit(msg.sender, msg.value);
    }
}
