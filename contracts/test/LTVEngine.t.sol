// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../core/LTVEngine.sol";

contract LTVEngineTest is Test {
    LTVEngine public engine;

    function setUp() public {
        engine = new LTVEngine();
    }

    function testCalculateLTV() public {
        LTVEngine.RiskFactors memory factors = LTVEngine.RiskFactors({
            consistency: 80,
            velocity: 70,
            recency: 90,
            volatility: 10,
            corridorRisk: 5
        });

        // Base 20 + 80 + 70 + 90 - 10 - 5 = 245
        // Clamped to MAX_LTV (85)
        uint256 ltv = engine.calculateLTV(factors);
        assertEq(ltv, 85);
    }

    function testLowScore() public {
         LTVEngine.RiskFactors memory factors = LTVEngine.RiskFactors({
            consistency: 0,
            velocity: 0,
            recency: 0,
            volatility: 50,
            corridorRisk: 50
        });
        
        // Base 20 - 50 - 50 = -80 -> 0
        uint256 ltv = engine.calculateLTV(factors);
        assertEq(ltv, 0);
    }
}
