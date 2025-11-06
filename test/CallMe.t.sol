// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test, console} from "forge-std/Test.sol";
import {CallMe, ICallMe} from "../src/CallMe.sol";
import {Caller} from "../src/Caller.sol";

contract CallMeTest is Test {
    CallMe callMe;
    Caller caller;
    address user = address(0x1337);

    function setUp() public {
        callMe = new CallMe();
        caller = new Caller();
        vm.deal(user, 3 ether);
    }

    function test_setCallMeValue() public {
        caller.setCallMeValue(ICallMe(address(callMe)), 123);
        assertEq(callMe.get(), 123);
    }

    function test_ValueForwarding() public {
        vm.prank(user);
        uint256 newBalance = caller.fund{value: 1 ether}(ICallMe(address(callMe)));
        assertEq(newBalance, 1 ether);
        assertEq(address(callMe).balance, 1 ether);
    }

    function test_LowLevelStuff() public {
        (bool success,) = caller.lowLevelSet(address(callMe), 123);
        assertTrue(success);
        assertEq(callMe.get(), 123);

        uint256 value = caller.lowLevelGet(address(callMe));
        assertEq(value, 123);
    }

    function test_SafeCall() public {
        bool ok = caller.safeCall(payable(address(callMe)));
        assertFalse(ok);
    }
}
