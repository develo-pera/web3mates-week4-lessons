// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Escrow {
    mapping(address => uint256) public credits;

    event Deposited(address indexed to, uint256 amount);
    event Withdrawn(address indexed from, uint256 amount);

    function deposit(address to) external payable {
        // check part
        require(msg.value > 0, "Amount must be greater than 0");
        // check part ends

        // effects part
        credits[to] += msg.value;
        emit Deposited(to, msg.value);
        // effects part ends

        // interactions part would go here, but we don't have in this case
    }

    function withdraw() external {
        // checks part
        uint256 amount = credits[msg.sender];
        require(amount > 0, "No credits to withdraw");
        // checks part end

        // effects part
        credits[msg.sender] = 0;
        // effects part ends

        // Interactions part
        (bool ok,) = payable(msg.sender).call{value: amount}("");
        require(ok, "Failed to withdraw");
        emit Withdrawn(msg.sender, amount);
        // Interactions part ends
    }
}
