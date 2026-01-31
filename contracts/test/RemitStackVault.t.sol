// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../core/RemitStackVault.sol";
import "../core/LTVEngine.sol";
import "../core/LoanManager.sol";
import "../core/CorridorRegistry.sol";
import "./MockERC20.sol";

contract RemitStackVaultTest is Test {
    RemitStackVault public vault;
    LTVEngine public ltvEngine;
    LoanManager public loanManager;
    CorridorRegistry public corridorRegistry;
    MockERC20 public usc;

    address public owner = address(1);
    address public relayer = address(2);
    address public user = address(3);

    function setUp() public {
        vm.startPrank(owner);
        
        usc = new MockERC20("USC", "USC");
        ltvEngine = new LTVEngine();
        corridorRegistry = new CorridorRegistry();
        loanManager = new LoanManager(address(usc));
        
        vault = new RemitStackVault(
            address(usc),
            address(ltvEngine),
            address(corridorRegistry),
            address(loanManager),
            relayer
        );

        loanManager.transferOwnership(address(vault));
        
        // Seed funds to vault
        usc.mint(address(vault), 1000000 * 10**18);
        
        // Setup corridor
        corridorRegistry.setCorridor("US-MX", 10, true);
        
        vm.stopPrank();
    }

    function testDepositRemittance() public {
        vm.prank(relayer);
        vault.depositRemittance(user, 500 * 10**18, "US-MX");
        
        (uint256 total,, uint256 count, uint256 ltv, uint256 limit) = vault.userStates(user);
        
        assertEq(total, 500 * 10**18);
        assertEq(count, 1);
        assertGt(ltv, 0);
        assertGt(limit, 0);
    }

    function testBorrow() public {
        // 1. Establish credit
        vm.startPrank(relayer);
        vault.depositRemittance(user, 1000 * 10**18, "US-MX");
        vault.depositRemittance(user, 1000 * 10**18, "US-MX");
        vm.stopPrank();

        (,,,, uint256 limit) = vault.userStates(user);

        // 2. Borrow
        vm.startPrank(user);
        vault.borrow(limit);
        
        assertEq(usc.balanceOf(user), limit);
        vm.stopPrank();
    }

    function testCannotBorrowAboveLimit() public {
        vm.prank(relayer);
        vault.depositRemittance(user, 1000 * 10**18, "US-MX");
        
        (,,,, uint256 limit) = vault.userStates(user);

        vm.prank(user);
        vm.expectRevert(Errors.InsufficientLiquidity.selector);
        vault.borrow(limit + 1);
    }
}
