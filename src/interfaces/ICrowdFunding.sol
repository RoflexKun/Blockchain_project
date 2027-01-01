// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

enum FundingState {
    Initial,
    Unfunded,
    Prefunded,
    Funded
}

interface ICrowdFunding {
    function owner() external view returns (address);
    function getState() external view returns (string memory);
    function getStateEnum() external view returns (FundingState);
    function fundingGoal() external view returns (uint256);
    function totalCollected() external view returns (uint256);
    function getNetAmount() external view returns (uint256);

    function registerTaxFunding(address taxFundingAddress) external;
    function setFundingGoal(uint256 goal) external;

    function contribute(uint256 amount) external;
    function withdraw(uint256 amount) external;

    function approveTaxCollection() external;
    function onTaxPaidDirectly(uint256 taxAmount) external;

    function transferToDistribute(address distributeFundingAddress) external;
}