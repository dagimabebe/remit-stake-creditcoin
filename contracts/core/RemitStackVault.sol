// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "./LTVEngine.sol";
import "./CorridorRegistry.sol";
import "./LoanManager.sol";
import "../libraries/Errors.sol";
import "../interfaces/IRemitStackVault.sol";

contract RemitStackVault is IRemitStackVault, Ownable, ReentrancyGuard {
    IERC20 public immutable uscToken;
    LTVEngine public immutable ltvEngine;
    CorridorRegistry public immutable corridorRegistry;
    LoanManager public immutable loanManager;

    address public relayer;

    struct UserState {
        uint256 totalRemitted;
        uint256 lastRemittanceTime;
        uint256 remittanceCount;
        uint256 currentLTV;
        uint256 creditLimit;
    }

    mapping(address => UserState) public userStates;
    // Simple history tracking for demo purposes - in prod, use events or specialized storage
    mapping(address => uint256[]) public remittanceHistory; 

    modifier onlyRelayer() {
        if (msg.sender != relayer) revert Errors.Unauthorized();
        _;
    }

    constructor(
        address _uscToken,
        address _ltvEngine,
        address _corridorRegistry,
        address _loanManager,
        address _relayer
    ) Ownable(msg.sender) {
        uscToken = IERC20(_uscToken);
        ltvEngine = LTVEngine(_ltvEngine);
        corridorRegistry = CorridorRegistry(_corridorRegistry);
        loanManager = LoanManager(_loanManager);
        relayer = _relayer;
    }

    function depositRemittance(
        address user, 
        uint256 amount, 
        string calldata corridorId
    ) external override onlyRelayer {
        UserState storage state = userStates[user];
        
        state.totalRemitted += amount;
        state.remittanceCount += 1;
        state.lastRemittanceTime = block.timestamp;
        
        remittanceHistory[user].push(amount);

        _updateCreditLimit(user, corridorId);
        
        emit RemittanceDeposited(user, amount, corridorId);
    }

    function _updateCreditLimit(address user, string memory corridorId) internal {
        UserState storage state = userStates[user];
        uint256 corridorRisk = corridorRegistry.getCorridorRisk(corridorId);
        
        // Simplified metric calculation for demo
        uint256 consistency = 80; // Placeholder: Logic to calculate std dev of amounts
        uint256 velocity = 70;    // Placeholder: Frequency score
        uint256 recency = 90;     // Just happened
        uint256 volatility = 10;  // Low volatility assumption for demo
        
        LTVEngine.RiskFactors memory factors = LTVEngine.RiskFactors({
            consistency: consistency,
            velocity: velocity,
            recency: recency,
            volatility: volatility,
            corridorRisk: corridorRisk
        });

        uint256 ltv = ltvEngine.calculateLTV(factors);
        state.currentLTV = ltv;

        // Credit Limit = Average Remittance * LTV / 100
        uint256 average = state.totalRemitted / state.remittanceCount;
        state.creditLimit = (average * ltv) / 100;

        emit LTVUpdated(user, ltv);
    }

    function borrow(uint256 amount) external override nonReentrant {
        UserState storage state = userStates[msg.sender];
        ILoanManager.Loan memory activeLoan = loanManager.getLoan(msg.sender);

        if (activeLoan.active) revert Errors.LoanAlreadyActive();
        if (amount > state.creditLimit) revert Errors.InsufficientLiquidity(); // Reusing error for limit
        
        // Check Vault balance
        uint256 balance = uscToken.balanceOf(address(this));
        if (balance < amount) revert Errors.InsufficientLiquidity();

        loanManager.requestLoan(msg.sender, amount, state.currentLTV);
        
        bool success = uscToken.transfer(msg.sender, amount);
        if (!success) revert Errors.Unauthorized(); // Transfer failed

        emit LoanIssued(msg.sender, amount);
    }

    function repay(uint256 amount) external override nonReentrant {
        ILoanManager.Loan memory activeLoan = loanManager.getLoan(msg.sender);
        if (!activeLoan.active) revert Errors.LoanNotActive();

        bool success = uscToken.transferFrom(msg.sender, address(this), amount);
        if (!success) revert Errors.Unauthorized();

        loanManager.repayLoan(msg.sender, amount);
        
        emit LoanRepaid(msg.sender, amount);
    }

    function setRelayer(address _relayer) external onlyOwner {
        relayer = _relayer;
    }
}
