// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../interfaces/ILoanManager.sol";
import "../libraries/Errors.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract LoanManager is ILoanManager, Ownable {
    IERC20 public immutable uscToken;
    
    mapping(address => Loan) public loans;

    constructor(address _uscToken) Ownable(msg.sender) {
        uscToken = IERC20(_uscToken);
    }

    function requestLoan(address borrower, uint256 amount, uint256 ltv) external override onlyOwner {
        if (loans[borrower].active) revert Errors.LoanAlreadyActive();
        
        // Transfer USC from vault (msg.sender) to borrower
        // In this architecture, Vault calls LoanManager, and Vault holds the funds.
        // Or LoanManager holds funds? 
        // Architecture says Vault -> Loans. Vault likely holds the capital.
        // So this function just records the loan state.
        
        loans[borrower] = Loan({
            borrower: borrower,
            principal: amount,
            startTime: block.timestamp,
            duration: 30 days,
            interestRate: 500, // 5% APR basis points
            active: true
        });
    }

    function repayLoan(address borrower, uint256 amount) external override onlyOwner {
        Loan storage loan = loans[borrower];
        if (!loan.active) revert Errors.LoanNotActive();

        // Simple logic: if repayment >= principal, close loan
        if (amount >= loan.principal) {
            loan.active = false;
            loan.principal = 0;
        } else {
            loan.principal -= amount;
        }
    }

    function getLoan(address borrower) external view override returns (Loan memory) {
        return loans[borrower];
    }
}
