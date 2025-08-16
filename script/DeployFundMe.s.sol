// SPDX-License-Identifier: MIT

pragma solidity 0.8.18;

import {Script} from "forge-std/Script.sol";

import {FundMe} from "../src/FundMe.sol";

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract DeployFundMe is Script {
    function run() external returns(FundMe){
        vm.startBroadcast();
        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
        // new FundMe(address(priceFeed));
        FundMe fundMe = new FundMe(address(priceFeed));

        vm.stopBroadcast();
        return fundMe;

    }
}
