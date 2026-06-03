// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "forge-std/Test.sol";
import "../src/Whitelist.sol";

contract WhitelistTest is Test {
    Whitelist whitelist;
    address owner;
    address user1;
    address user2;

    function setUp() public {
        owner = address(this);
        user1 = address(0x1234);
        user2 = address(0x5678);
        whitelist = new Whitelist();
    }

    function testInitialCount() public view {
        assertEq(whitelist.getWhitelistedCount(), 0);
    }

    function testAddAddress() public {
        whitelist.addAddress(user1);
        assertEq(whitelist.getWhitelistedCount(), 1);
        assertTrue(whitelist.checkAddress(user1));
    }

    function testRemoveAddress() public {
        whitelist.addAddress(user1);
        whitelist.removeAddress(user1);
        assertEq(whitelist.getWhitelistedCount(), 0);
        assertFalse(whitelist.checkAddress(user1));
    }

    function testCannotAddDuplicate() public {
        whitelist.addAddress(user1);
        vm.expectRevert("Address already whitelisted");
        whitelist.addAddress(user1);
    }

    function testCannotRemoveNonWhitelisted() public {
        vm.expectRevert("Address not whitelisted");
        whitelist.removeAddress(user1);
    }

    function testOnlyOwnerCanAdd() public {
        vm.prank(user1);
        vm.expectRevert("Only owner can manage whitelist");
        whitelist.addAddress(user2);
    }

    function testOnlyOwnerCanRemove() public {
        whitelist.addAddress(user1);
        vm.prank(user1);
        vm.expectRevert("Only owner can manage whitelist");
        whitelist.removeAddress(user1);
    }

    function testAddressAddedEvent() public {
        vm.expectEmit(true, true, true, true);
        emit Whitelist.AddressAdded(user1);
        whitelist.addAddress(user1);
    }

    function testAddressRemovedEvent() public {
        whitelist.addAddress(user1);
        vm.expectEmit(true, true, true, true);
        emit Whitelist.AddressRemoved(user1);
        whitelist.removeAddress(user1);
    }

    function testMultipleAddresses() public {
        whitelist.addAddress(user1);
        whitelist.addAddress(user2);
        assertEq(whitelist.getWhitelistedCount(), 2);
        assertTrue(whitelist.checkAddress(user1));
        assertTrue(whitelist.checkAddress(user2));
    }
}
