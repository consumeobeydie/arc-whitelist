// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Whitelist {
    address public owner;
    uint256 public whitelistedCount;

    mapping(address => bool) public isWhitelisted;

    event AddressAdded(address indexed account);
    event AddressRemoved(address indexed account);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can manage whitelist");
        _;
    }

    constructor() {
        owner = msg.sender;
        whitelistedCount = 0;
    }

    function addAddress(address account) public onlyOwner {
        require(!isWhitelisted[account], "Address already whitelisted");
        isWhitelisted[account] = true;
        whitelistedCount++;
        emit AddressAdded(account);
    }

    function removeAddress(address account) public onlyOwner {
        require(isWhitelisted[account], "Address not whitelisted");
        isWhitelisted[account] = false;
        whitelistedCount--;
        emit AddressRemoved(account);
    }

    function checkAddress(address account) public view returns (bool) {
        return isWhitelisted[account];
    }

    function getWhitelistedCount() public view returns (uint256) {
        return whitelistedCount;
    }
}
