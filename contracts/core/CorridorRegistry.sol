// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../libraries/Errors.sol";

contract CorridorRegistry {
    struct Corridor {
        string id;
        uint256 riskScore; // 0-100, higher is riskier
        bool active;
    }

    mapping(string => Corridor) public corridors;
    address public owner;

    event CorridorUpdated(string indexed id, uint256 riskScore, bool active);

    modifier onlyOwner() {
        if (msg.sender != owner) revert Errors.Unauthorized();
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function setCorridor(string memory id, uint256 riskScore, bool active) external onlyOwner {
        corridors[id] = Corridor(id, riskScore, active);
        emit CorridorUpdated(id, riskScore, active);
    }

    function getCorridorRisk(string memory id) external view returns (uint256) {
        if (!corridors[id].active) revert Errors.InvalidCorridor();
        return corridors[id].riskScore;
    }
}
