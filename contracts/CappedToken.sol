// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title CappedToken
/// @notice A fixed-supply ERC20-style token. The cap is enforced on every mint
/// path, and there is no privileged mint that bypasses it.
contract CappedToken {
    string public name = "Capped Token";
    string public symbol = "CAP";
    uint8 public decimals = 18;

    uint256 public constant MAX_SUPPLY = 1_000_000 * 10 ** 18;

    uint256 public totalSupply;
    mapping(address => uint256) public balanceOf;

    event Transfer(address indexed from, address indexed to, uint256 amount);

    function mint(address to, uint256 amount) external {
        require(to != address(0), "zero address");
        require(totalSupply + amount <= MAX_SUPPLY, "cap exceeded");
        totalSupply += amount;
        balanceOf[to] += amount;
        emit Transfer(address(0), to, amount);
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        require(balanceOf[msg.sender] >= amount, "insufficient balance");
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }
}
