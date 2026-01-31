// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../core/LoanManager.sol";
import "./MockERC20.sol";

contract LoanFlowTest is Test {
    LoanManager public loanManager;
    MockERC20 public usc;
    address public owner = address(1);
    address public user = address(2);

    function setUp() public {
        vm.startPrank(owner);
        usc = new MockERC20("USC", "USC");
        loanManager = new LoanManager(address(usc));
        vm.stopPrank();
    }

    function testRequestLoan() public {
        vm.prank(owner);
        loanManager.requestLoan(user, 1000, 50);
        
        ILoanManager.Loan memory loan = loanManager.getLoan(user);
        assertEq(loan.principal, 1000);
        assertTrue(loan.active);
    }
}
