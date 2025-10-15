// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import {Greeting} from "../src/Greeting.sol";

contract GreetingTest is Test {
    Greeting greeting;

    function setUp() public {
        greeting = new Greeting("Hello, Web3Compass!");
    }

    function testGreet() public {
        string memory g = greeting.greet();
        assertEq(g, "Hello, Web3Compass!");
    }

    function testSetGreeting() public {
        greeting.setGreeting("Hi");
        assertEq(greeting.greet(), "Hi");
    }
}
