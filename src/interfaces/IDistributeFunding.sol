// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

interface IDistributeFunding {
    function addShareholder(address shareholder, uint256 percentage) external;
    function receiveFunds(address crowdFunding, uint256 netAmount) external;
    function claim() external;

    function fundsReceived() external view returns (bool);
    function totalReceived() external view returns (uint256);
    function totalPercentage() external view returns (uint256);
}