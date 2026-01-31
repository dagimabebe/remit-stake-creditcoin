// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IPriceOracle {
    function getLatestPrice(address token) external view returns (uint256);
    function getDecimals(address token) external view returns (uint8);
}
