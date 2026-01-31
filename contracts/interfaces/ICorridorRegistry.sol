// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface ICorridorRegistry {
    function getCorridorRisk(string memory id) external view returns (uint256);
}
