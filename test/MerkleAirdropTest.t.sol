// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
// import { ZkSyncChainChecker } from "lib/foundry-devops/src/ZkSyncChainChecker.sol"; // If using foundry-devops
import {MerkleAirdrop} from "../src/MerkleAirdrop.sol";
import {BegalToken} from "../src/BegalToken.sol";
import {DeployMerkleAirdrop} from "../script/DeployMerkleAirdrop.s.sol";

contract MerkleAirdropTest is Test {
    MerkleAirdrop airdrop;
    BegalToken token;

    bytes32 public ROOT = 0xaa5d581231e596618465a56aa0f5870ba6e20785fe436d5bfb82b08662ccc7c4;
    uint256 public AMOUNT_TO_CLAIM = 25 * 1e18;
    uint256 public AMOUNT_TO_SEND = AMOUNT_TO_CLAIM * 4;
    bytes32 proof1 = 0x0fd7c981d39bece61f7499702bf59b3114a90e66b51ba2c53abdf7b62986c00a;
    bytes32 proof2 = 0xe5ebd1e1b5a5478a944ecab36a9a954ac3b6b8216875f6524caa7a1d87096576;
    bytes32[] public PROOF = [proof1, proof2];
    address public gasPayer;
    address user;
    uint256 userPrivateKey;

    function setUp() public {
        // if (condition) {
            // DeployMerkleAirdrop deployer = new DeployMerkleAirdrop();
            // (airdrop, token) = deployer.run();
        // } else {
        //     token = new BegalToken();
        //     airdrop = new MerkleAirdrop(ROOT, token);
        //     token.mint(token.owner(), AMOUNT_TO_SEND);
        //     token.transfer(address(airdrop), AMOUNT_TO_SEND);
        // }
        DeployMerkleAirdrop deployer = new DeployMerkleAirdrop();
        (airdrop, token) = deployer.run();
        (user, userPrivateKey) = makeAddrAndKey("user");
        gasPayer = makeAddr("gasPayer");
    }

    function testUsersCanClaim() public {
        uint256 startingBalance = token.balanceOf(user);
        bytes32 digest = airdrop.getMessageHash(user, AMOUNT_TO_CLAIM);

        (uint8 v, bytes32 r, bytes32 s) = vm.sign(userPrivateKey, digest);

        vm.prank(gasPayer);
        airdrop.claim(user, AMOUNT_TO_CLAIM, PROOF, v, r, s);

        uint256 endBalance = token.balanceOf(user);
        console.log("ending balance:", endBalance);

        assertEq(endBalance - startingBalance, AMOUNT_TO_CLAIM);
    }
}