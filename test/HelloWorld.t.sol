pragma solidity ^0.8.17;

import "forge-std/Test.sol";
import "../src/HelloWorld.sol";

contract HelloWorldTest is Test {
    HelloWorld hello;

    function setUp() public {
        hello = new HelloWorld();
    }

    function testInitialMessage() public {
        assertEq(hello.getMessage(), "Hello, World!");
    }

    function testSetMessage() public {
        hello.setMessage("GM Foundry!");
        assertEq(hello.getMessage(), "GM Foundry!");
    }
}