// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";

import {FreeWorld} from "../contracts/FreeWorld.sol";
import {FreeWorldElectionRegistry} from "../contracts/FreeWorldElectionRegistry.sol";
import {FreeWorldUserRegistry} from "../contracts/FreeWorldUserRegistry.sol";

contract FreeWorldTest is Test {
    FreeWorld internal freeWorld;
    FreeWorldElectionRegistry internal elections;
    FreeWorldUserRegistry internal users;

    address internal user = makeAddr("user");

    function setUp() public {
        users = new FreeWorldUserRegistry(address(this));
        elections = new FreeWorldElectionRegistry(address(this));
        freeWorld = new FreeWorld(address(this), payable(address(users)), payable(address(elections)));

        users.setParent(payable(address(freeWorld)));
        elections.setParent(payable(address(freeWorld)));
    }

    function testDeploymentWiresRegistriesAndRoles() public view {
        assertEq(freeWorld.name(), "Free World");
        assertEq(freeWorld.symbol(), "FWC");
        assertEq(address(freeWorld.users()), address(users));
        assertEq(address(freeWorld.elections()), address(elections));
        assertEq(users.parent(), address(freeWorld));
        assertEq(elections.parent(), address(freeWorld));
        assertTrue(users.hasRole(users.VERIFIER_ROLE(), address(freeWorld)));
        assertTrue(elections.hasRole(elections.MANAGER_ROLE(), address(freeWorld)));
    }

    function testUserCanRegisterAndAdminCanVerify() public {
        vm.prank(user, user);
        users.register();

        assertTrue(users.isRegistered(user));

        freeWorld.verifyUser(user);

        assertTrue(users.isVerified(user));
        assertEq(users.balanceOf(user), 1);
        assertEq(users.verifiedUsers(), 1);
    }

    function testMintTracksGrossMintAndBurnsTwoThirds() public {
        uint256 amount = freeWorld.MIN_SUPPLY_PER_MINT();
        uint256 cost = (amount * freeWorld.MINT_PRICE()) / 1 ether;
        vm.deal(user, cost);

        vm.prank(user);
        freeWorld.mint{value: cost}(amount);

        assertEq(freeWorld.totalMinted(), amount);
        assertEq(freeWorld.totalSupply(), amount / 3);
        assertEq(freeWorld.balanceOf(user), amount / 3);
    }

    function testVerifiedUserCanCreateElection() public {
        vm.prank(user, user);
        users.register();
        freeWorld.verifyUser(user);

        uint256 amount = freeWorld.MIN_SUPPLY_PER_MINT();
        uint256 mintCost = (amount * freeWorld.MINT_PRICE()) / 1 ether;
        vm.deal(user, mintCost);

        vm.prank(user, user);
        (, uint256 tokenId) = freeWorld.createElection{value: mintCost}(hex"01", hex"02", "election.json");

        assertEq(tokenId, 1);
        assertEq(freeWorld.activeElections(user), tokenId);
        assertEq(elections.ownerOf(tokenId), user);
        assertEq(freeWorld.balanceOf(user), 0);
        assertEq(freeWorld.balanceOf(address(elections)), freeWorld.CREATE_FWO_FEE());
    }
}
