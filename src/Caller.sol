// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ICallMe, CallMe} from "./CallMe.sol";

contract Caller {
    function setCallMeValue(ICallMe target, uint256 v) external {
        target.set(v);
    }

    function fund(ICallMe target) external payable returns (uint256) {
        return target.pay{value: msg.value}();
    }

    function lowLevelSet(address target, uint256 value) external returns (bool, bytes memory) {
        (bool success, bytes memory returnData) = target.call(abi.encodeWithSignature("set(uint256)", value));

        return (success, returnData);
    }

    function lowLevelGet(address target) external view returns (uint256 value) {
        (bool ok, bytes memory data) = target.staticcall(abi.encodeWithSignature("get()"));
        require(ok, "Failed to get value");
        return abi.decode(data, (uint256));
    }

    function safeCall(address payable target) external pure returns (bool ok) {
        CallMe callMe = CallMe(target);
        try callMe.alwaysRevert() {
            return true;
        } catch {
            return false;
        }
    }
}
