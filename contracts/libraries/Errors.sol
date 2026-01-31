// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

library Errors {
    error ZeroAddress();
    error ZeroAmount();
    error Unauthorized();
    error InsufficientLiquidity();
    error LoanNotActive();
    error LoanAlreadyActive();
    error InvalidLTV();
    error StalePrice();
    error InvalidCorridor();
    error SlippageExceeded();
}
