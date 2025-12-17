// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {MyMultiToken1155} from "../src/MyMultiToken1155.sol";

contract MyMultiToken1155Test is Test {
    MyMultiToken1155 multiToken;
    address owner = address(1);
    address user = address(2);
    string baseURI = "https://example.com/metadata/";

    function setUp() public {
        vm.prank(owner);
        multiToken = new MyMultiToken1155(owner, baseURI);
    }

    function testDeployment() public view {
        assertEq(multiToken.owner(), owner);
        assertEq(multiToken.getBaseURI(), baseURI);
    }

    function testOwnerCanMint() public {
        uint256 id = multiToken.ID_GOLD();
        uint256 amount = 100;

        vm.prank(owner);
        multiToken.mint(user, id, amount, "");

        assertEq(multiToken.balanceOf(user, id), amount);
    }

    function testNonOwnerCannotMint() public {
        uint256 id = multiToken.ID_GOLD();
        uint256 amount = 100;

        vm.prank(user);
        vm.expectRevert(abi.encodeWithSelector(MyMultiToken1155.MyMultiToken1155__NotOwner.selector));
        multiToken.mint(user, id, amount, "");
    }

    function testOwnerCanMintBatch() public {
        uint256[] memory ids = new uint256[](2);
        ids[0] = multiToken.ID_GOLD();
        ids[1] = multiToken.ID_SILVER();
        uint256[] memory amounts = new uint256[](2);
        amounts[0] = 50;
        amounts[1] = 75;

        vm.prank(owner);
        multiToken.mintBatch(user, ids, amounts, "");

        assertEq(multiToken.balanceOf(user, ids[0]), amounts[0]);
        assertEq(multiToken.balanceOf(user, ids[1]), amounts[1]);
    }

    function testBalanceOfBatch() public {
        uint256[] memory ids = new uint256[](2);
        ids[0] = multiToken.ID_GOLD();
        ids[1] = multiToken.ID_SILVER();
        uint256[] memory amounts = new uint256[](2);
        amounts[0] = 50;
        amounts[1] = 75;

        vm.prank(owner);
        multiToken.mintBatch(user, ids, amounts, "");

        address[] memory addresses = new address[](2);
        addresses[0] = user;
        addresses[1] = user;
        uint256[] memory balances = multiToken.balanceOfBatch(addresses, ids);
        assertEq(balances[0], amounts[0]);
        assertEq(balances[1], amounts[1]);
    }

    function testSafeTransferFrom() public {
        uint256 id = multiToken.ID_GOLD();
        uint256 amount = 100;

        vm.prank(owner);
        multiToken.mint(user, id, amount, "");

        vm.prank(user);
        multiToken.safeTransferFrom(user, owner, id, 50, "");

        assertEq(multiToken.balanceOf(user, id), 50);
        assertEq(multiToken.balanceOf(owner, id), 50);
    }

    function testSafeBatchTransferFrom() public {
        uint256[] memory ids = new uint256[](2);
        ids[0] = multiToken.ID_GOLD();
        ids[1] = multiToken.ID_SILVER();
        uint256[] memory amounts = new uint256[](2);
        amounts[0] = 50;
        amounts[1] = 75;

        vm.prank(owner);
        multiToken.mintBatch(user, ids, amounts, "");

        vm.prank(user);
        multiToken.safeBatchTransferFrom(user, owner, ids, amounts, "");

        assertEq(multiToken.balanceOf(user, ids[0]), 0);
        assertEq(multiToken.balanceOf(user, ids[1]), 0);
        assertEq(multiToken.balanceOf(owner, ids[0]), amounts[0]);
        assertEq(multiToken.balanceOf(owner, ids[1]), amounts[1]);
    }

    function testSetBaseURI() public {
        string memory newURI = "https://newexample.com/metadata/";

        vm.prank(owner);
        multiToken.setBaseURI(newURI);

        assertEq(multiToken.getBaseURI(), newURI);
    }

    function testNonOwnerCannotSetBaseURI() public {
        string memory newURI = "https://newexample.com/metadata/";

        vm.prank(user);
        vm.expectRevert(abi.encodeWithSelector(MyMultiToken1155.MyMultiToken1155__NotOwner.selector));
        multiToken.setBaseURI(newURI);
    }
}