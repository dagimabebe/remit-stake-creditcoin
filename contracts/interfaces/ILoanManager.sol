// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface ILoanManager {
    struct Loan {
        address borrower;
        uint256 principal;
        uint256 startTime;
        uint256 duration;
        uint256 interestRate;
        bool active;
    }

    function requestLoan(address borrower, uint256 amount, uint256 ltv) external;
    function repayLoan(address borrower, uint256 amount) external;
    function getLoan(address borrower) external view returns (Loan memory);
}
