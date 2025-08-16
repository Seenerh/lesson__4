// SPDX-License-Identifier: MIT

pragma solidity 0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {FundFundMe} from "../../script/Interactions.s.sol";
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract InteractionsTeat is Test {

     FundMe public fundMe;

    address USER = makeAddr("user");
    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant STARTING_BALANCE = 10 ether;
    uint256 constant GAS_PRICE = 1;
    function setup() external {
        DeployFundMe deploy = new DeployFundMe(); 
        fundMe = deploy.run();
        vm.deal(USER, STARTING_BALANCE);
}

    function testUserCanFundInteractions() external {
        FundFundMe fundFundMe = new FundFundMe();
        vm.prank(USER);
         vm.deal(
            USER, 1e18);
        fundFundMe.fundFundMe(address(fundMe));
        address funder = fundMe.getFunder(0);
        assertEq(funder, USER);
        
    }
}