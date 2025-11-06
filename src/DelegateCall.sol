// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract LogicContract {
    uint256 public num;
    address public sender;

    function setVars(uint256 _num) public payable {
        num = _num;
        sender = msg.sender;
    }
}

contract CallerContract {
    uint256 public num;
    address public sender;

    // normal call - changes Logic's storage
    function normalCall(address _logic, uint256 _num) external {
        (bool ok,) = _logic.call(abi.encodeWithSignature("setVars(uint256)", _num));
        require(ok);
    }

    // delegatecall - executes Logic's code, but modifies THIS contract’s storage
    function delegateCall(address _logic, uint256 _num) external {
        (bool ok,) = _logic.delegatecall(abi.encodeWithSignature("setVars(uint256)", _num));
        require(ok);
    }
}
