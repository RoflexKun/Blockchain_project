// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

interface ITaxFunding {
    function SERVICE_FEE() external view returns (uint256);

    function setTaxConfig(
        uint256 threshold,
        uint256 rateBelowThreshold,
        uint256 rateAboveThreshold
    ) external;

    function isConfigured() external view returns (bool);
    function calculateTax(uint256 amount) external view returns (uint256);

    function registerCrowdFunding() external;
    function notifyCollectionStarted() external;

    function payTaxDirectly(address crowdFunding) external;
    function verifyAndCollectTax(address crowdFunding) external;

    function isTaxPaid(address crowdFunding) external view returns (bool);
    function isBlacklisted(address crowdFunding) external view returns (bool);
}