// SPDX-License-Identifier: MIT

// fund
// withdraw

pragma solidity ^0.8.18;

import {Script, console} from "forge-std/Script.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../src/FundMe.sol";


contract FundFundMe is Script {
    uint256 constant SEND_VALUE = 0.01 ether;

    function fundFundMe (address mostRecentDeployeed) public {

        FundMe(payable(mostRecentDeployeed)).fund{value: SEND_VALUE}();
        console.log("Funded FundMe contract at address:", mostRecentDeployeed);
        console.log("Sent value:", SEND_VALUE);
    } 

     function run() external {
        address mostRecentDeployed = DevOpsTools.get_most_recent_deployment(
            "FundMe", 
            block.chainid);

            vm.startBroadcast();

            fundFundMe(
                mostRecentDeployed
            );
            vm.stopBroadcast();

    }
}


contract WithdrawFundMe is Script {
   
}

