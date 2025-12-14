// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Script, console} from "forge-std/Script.sol";
import {ERC20Token} from "../src/token.sol";

contract Deploy is Script {
    function run() public {
        vm.startBroadcast();

        ERC20Token token = new ERC20Token("TestDeployToken", "TDT", 1000);

        console.log("Token deployed at: ", address(token));
        console.log("Total supply: ", token.totalSupply() / 10 ** 18);
        console.log("Owner balance: ", token.balanceOf(msg.sender)/ 10 ** 18);

        vm.stopBroadcast();
    }
}