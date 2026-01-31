// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IRemitStackVault {
    event RemittanceDeposited(address indexed user, uint256 amount, string corridorId);
    event LTVUpdated(address indexed user, uint256 newLTV);
    event LoanIssued(address indexed user, uint256 amount);
    event LoanRepaid(address indexed user, uint256 amount);

    function depositRemittance(address user, uint256 amount, string calldata corridorId) external;
    function borrow(uint256 amount) external;
    function repay(uint256 amount) external;
}
