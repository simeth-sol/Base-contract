// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {Greeting} from "../src/Greeting.sol";

contract DeployGreeting is Script {
    function run() external {
        // The greeting message to pass to the constructor
        string memory initialGreeting = "Hello, Web3Compass!";
        
        // Start broadcasting transactions
        vm.startBroadcast();
        
        // Deploy the contract with the constructor argument
        Greeting greeting = new Greeting(initialGreeting);
        
        // Log the deployed contract address
        console.log("Greeting contract deployed to:", address(greeting));
        
        vm.stopBroadcast();
    }
}
