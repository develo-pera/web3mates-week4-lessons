// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

interface ICallMe {
    function set(uint256 value) external;
    function get() external view returns (uint256);
    function pay() external payable returns (uint256 balanceAfter);
}

contract CallMe is ICallMe {
    uint256 private _v;

    event Set(uint256 value);
    event Paid(address indexed sender, uint256 amount, uint256 balance);

    function set(uint256 value) external {
        _v = value;
        emit Set(value);
    }

    function get() external view returns (uint256) {
        return _v;
    }

    function pay() external payable returns (uint256 balanceAfter) {
        emit Paid(msg.sender, msg.value, address(this).balance);
        return address(this).balance;
    }

    function alwaysRevert() external pure {
        revert("Always revert");
    }

    receive() external payable {
        emit Paid(msg.sender, msg.value, address(this).balance);
    }
}
