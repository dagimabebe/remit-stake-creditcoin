// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../interfaces/IPriceOracle.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract RiskOracleAdapter is Ownable {
    IPriceOracle public priceOracle;
    
    mapping(string => address) public assetFeeds;

    constructor(address _priceOracle) Ownable(msg.sender) {
        priceOracle = IPriceOracle(_priceOracle);
    }

    function setAssetFeed(string memory asset, address feed) external onlyOwner {
        assetFeeds[asset] = feed;
    }

    function getAssetPrice(string memory asset) external view returns (uint256) {
        // In a real implementation, this would call Chainlink AggregatorV3Interface
        // via the IPriceOracle or directly.
        // For this hackathon demo, we return a mock value or call our simplified oracle.
        return 100000000; // $1.00
    }
}
