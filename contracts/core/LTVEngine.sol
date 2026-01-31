// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../libraries/MathLib.sol";
import "../libraries/Errors.sol";

contract LTVEngine {
    using MathLib for uint256;

    uint256 public constant MAX_LTV = 85; // 85%
    uint256 public constant BASE_LTV = 20; // 20%

    struct RiskFactors {
        uint256 consistency;
        uint256 velocity;
        uint256 recency;
        uint256 volatility;
        uint256 corridorRisk;
    }

    function calculateLTV(RiskFactors memory factors) public pure returns (uint256) {
        // Factors are normalized to 0-100 scale in input, but result is percentage 0-100
        // We assume inputs are weighted contributions to the LTV percentage points
        
        int256 ltv = int256(BASE_LTV) + 
                     int256(factors.consistency) + 
                     int256(factors.velocity) + 
                     int256(factors.recency) - 
                     int256(factors.volatility) - 
                     int256(factors.corridorRisk);

        if (ltv < 0) return 0;
        
        return MathLib.min(uint256(ltv), MAX_LTV);
    }
}
