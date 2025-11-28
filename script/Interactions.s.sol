// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;    

// Fund
// Withdraw

import {Script} from "forge-std/Script.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../src/FundMe.sol";

Contract FundFundME is Script {
        uint256 constant SEND_VALUE = 0.1 ether;
        function fundFundMe(address mostRecentlyDeployedFundMe) public {
            vm.startBroadcast();
            FundMe(payable(mostRecentlyDeployedFundMe)).fund{value: SEND_VALUE}();
            vm.stopBroadcast();
        }
        function run() external {
            address mostRecentlyDeployedFundMe = DevOpsTools.get_most_recent_deployment(
                "FundMe",
                block.chainid
        );
            fundFundMe(mostRecentlyDeployedFundMe);
    }
}
