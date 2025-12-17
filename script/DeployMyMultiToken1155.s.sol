// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {MyMultiToken1155} from "../src/MyMultiToken1155.sol";

contract DeployMyMultiToken1155 is Script {
    function run() external {
        // Read environment variables
        address initialOwner = vm.envAddress("INITIAL_OWNER");
        string memory baseURI = vm.envString("BASE_URI");

        // Start broadcast - Foundry will use Keystroke for signing
        vm.startBroadcast();

        // Deploy the contract
        MyMultiToken1155 multiToken = new MyMultiToken1155(initialOwner, baseURI);

        // Log the deployed address
        console.log("MyMultiToken1155 deployed at:", address(multiToken));

        vm.stopBroadcast();
    }
}