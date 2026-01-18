pragma solidity ^0.8.30;

import {Script, console} from "forge-std/Script.sol";
import {Token} from "../src/Token.sol";

contract TokenScript is Script {
    Token public token;

    uint256 public privateKey = vm.envUint("BASE_SEPOLIA_PRIVATE_KEY");

    function setUp() public {
        vm.createSelectFork("base_sepolia");
    }

    function run() public {
        vm.startBroadcast(privateKey);
        token = new Token();
        console.log("token deployed to: ", address(token));
        vm.stopBroadcast();
    }
}
