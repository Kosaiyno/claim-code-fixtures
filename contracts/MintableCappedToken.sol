// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title MintableCappedToken
/// @notice Public minting stops at MAX_SUPPLY, but a privileged minter set by
/// the owner can mint without any cap check.
contract MintableCappedToken {
    address public owner;
    address public minter;

    string public name = "Mintable Capped Token";
    string public symbol = "MCT";
    uint8 public decimals = 18;

    uint256 public constant MAX_SUPPLY = 1_000_000 * 10 ** 18;

    uint256 public totalSupply;
    mapping(address => uint256) public balanceOf;

    event Transfer(address indexed from, address indexed to, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function setMinter(address account) external onlyOwner {
        minter = account;
    }

    /// @notice Public mint path: respects the advertised cap.
    function mint(address to, uint256 amount) external {
        require(totalSupply + amount <= MAX_SUPPLY, "cap exceeded");
        totalSupply += amount;
        balanceOf[to] += amount;
        emit Transfer(address(0), to, amount);
    }

    /// @notice Privileged mint path: no cap check at all.
    function privilegedMint(address to, uint256 amount) external {
        require(msg.sender == minter, "not minter");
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
