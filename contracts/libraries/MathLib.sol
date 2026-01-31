// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

library MathLib {
    function min(uint256 a, uint256 b) internal pure returns (uint256) {
        return a < b ? a : b;
    }

    function max(uint256 a, uint256 b) internal pure returns (uint256) {
        return a > b ? a : b;
    }

    function clamp(uint256 value, uint256 minVal, uint256 maxVal) internal pure returns (uint256) {
        return max(minVal, min(value, maxVal));
    }
}
