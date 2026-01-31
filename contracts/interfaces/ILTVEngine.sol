// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface ILTVEngine {
    struct RiskFactors {
        uint256 consistency;
        uint256 velocity;
        uint256 recency;
        uint256 volatility;
        uint256 corridorRisk;
    }

    function calculateLTV(RiskFactors memory factors) external pure returns (uint256);
}
