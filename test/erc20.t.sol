//SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";

import {ERC20} from "../src/ERC20.sol";

contract ERC20Test is Test{
    ERC20 public erc20;

    string name = "My-Token";
    string symbol = "Mtk";
    uint8 decimals = 6;
    address adminAddress = address(0x123);
    address addr1 = address(0x456);
    address addr2 = address(0x789);
    address zeroAddress = address(0);

    error InsufficientFundsError();


    function setUp() public {
        erc20 = new ERC20(name, symbol, decimals, adminAddress);
        vm.prank(adminAddress);
        erc20.mint(adminAddress, 1000 ** decimals);
    }

    function test_Deployment() public view{
        assertEq(erc20.name(), name);
        assertEq(erc20.symbol(), symbol);
        assertEq(erc20.decimals(), decimals);
        assertEq(erc20.adminAddress(), adminAddress);
        assertEq(erc20.balanceOf(adminAddress), 1000 ** decimals);
    }

    function test_TransferRevertedWhen_SenderHasInsufficientFunds() public{
        assertEq(erc20.balanceOf(addr1), 0);
        vm.startPrank(addr1);
        vm.expectRevert(InsufficientFundsError.selector);
        erc20.transfer(addr2, 500);
        vm.stopPrank();


        // vm.startPrank(addr2);
        // erc20.transfer(addr2, 500);
        // vm.stopPrank();


    }

    function test_TransferRevertedWhen_callerIsZeroAddress() public{
        vm.prank(zeroAddress);
        vm.expectRevert("Invalid caller");
        erc20.transfer(addr1, 1 ** decimals);
    }

    function test_Transfer_BalanceChanged() public{
        uint256 initialAdminBalance = erc20.balanceOf(adminAddress);
        uint256 initialRecepientBalance = erc20.balanceOf(addr1);
        uint 256 transferAmount = 5 ** decimals;

        assertEq(initialAdminBalance, 1000 ** decimals);
        assertEq(initialRecepientBalance, 0);

        vm.startPrank(adminAddress);
        erc20.transfer(addr1, transferAmount);

        uint 256 currentBalance = erc20.balanceOf(adminAddress);
        uint 256 currentRecepientBalance = erc20.balanceOf(addr1);

        assertEq(currentAdminBalance, initialAdminBalance - transferAmount );
        assertEq(cuurentRecepientBalance, initialRecepientBalance + transferAmount)
    }

}
```