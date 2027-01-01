// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

interface IFundingToken is IERC20 {
    function tokenPrice() external view returns (uint256);
    function setTokenPrice(uint256 newPriceInWei) external;
    function buyTokens(uint256 amount) external payable;
    function withdrawETH() external;
}