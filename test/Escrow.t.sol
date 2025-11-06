// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Escrow} from "../src/Escrow.sol";

contract EscrowTest is Test {
    Escrow escrow;
    address alice = address(0x1337);
    address bob = address(0x1338);

    function setUp() public {
        escrow = new Escrow();
        vm.deal(alice, 10 ether);
        vm.deal(bob, 1 ether);
    }

    function test_DepositAndWithdraw() public {
        vm.prank(alice);
        escrow.deposit{value: 1 ether}(bob);
        assertEq(escrow.credits(bob), 1 ether);

        uint256 bobBalanceBefore = bob.balance;
        vm.prank(bob);
        escrow.withdraw();
        assertEq(bob.balance, bobBalanceBefore + 1 ether);
        assertEq(escrow.credits(bob), 0);
    }
}
