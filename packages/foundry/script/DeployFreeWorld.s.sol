// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console2} from "forge-std/Script.sol";

import {FreeWorld} from "../contracts/FreeWorld.sol";
import {FreeWorldElectionRegistry} from "../contracts/FreeWorldElectionRegistry.sol";
import {FreeWorldUserRegistry} from "../contracts/FreeWorldUserRegistry.sol";

contract DeployFreeWorld is Script {
    error MissingDeployerPrivateKey(uint256 chainId);

    uint256 private constant DEFAULT_ANVIL_PRIVATE_KEY =
        0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80;
    uint256 private constant LOCAL_CHAIN_ID = 31337;

    function run()
        external
        returns (FreeWorldUserRegistry users, FreeWorldElectionRegistry elections, FreeWorld freeWorld)
    {
        uint256 deployerPrivateKey = _deployerPrivateKey();
        address deployer = vm.addr(deployerPrivateKey);

        vm.startBroadcast(deployerPrivateKey);

        users = new FreeWorldUserRegistry(deployer);
        elections = new FreeWorldElectionRegistry(deployer);
        freeWorld = new FreeWorld(deployer, payable(address(users)), payable(address(elections)));

        users.setParent(payable(address(freeWorld)));
        elections.setParent(payable(address(freeWorld)));

        vm.stopBroadcast();

        _writeDeployment(users, elections, freeWorld);

        console2.log("FreeWorldUserRegistry deployed at", address(users));
        console2.log("FreeWorldElectionRegistry deployed at", address(elections));
        console2.log("FreeWorld deployed at", address(freeWorld));
    }

    function _deployerPrivateKey() private view returns (uint256) {
        if (vm.envExists("DEPLOYER_PRIVATE_KEY")) {
            return vm.envUint("DEPLOYER_PRIVATE_KEY");
        }

        if (block.chainid != LOCAL_CHAIN_ID) {
            revert MissingDeployerPrivateKey(block.chainid);
        }

        return DEFAULT_ANVIL_PRIVATE_KEY;
    }

    function _writeDeployment(FreeWorldUserRegistry users, FreeWorldElectionRegistry elections, FreeWorld freeWorld)
        private
    {
        string memory objectKey = "deployment";
        string memory json = vm.serializeUint(objectKey, "chainId", block.chainid);
        json = vm.serializeAddress(objectKey, "FreeWorldUserRegistry", address(users));
        json = vm.serializeAddress(objectKey, "FreeWorldElectionRegistry", address(elections));
        json = vm.serializeAddress(objectKey, "FreeWorld", address(freeWorld));

        vm.createDir("deployments", true);
        vm.writeJson(json, string.concat("deployments/", vm.toString(block.chainid), ".json"));
    }
}
