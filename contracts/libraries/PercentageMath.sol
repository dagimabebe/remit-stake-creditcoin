// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

library PercentageMath {
    uint256 internal constant PERCENT_FACTOR = 1e4;

    function percentMul(uint256 value, uint256 factor) internal pure returns (uint256) {
        return (value * factor) / PERCENT_FACTOR;
    }
}
