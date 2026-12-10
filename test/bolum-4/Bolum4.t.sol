// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {IERC20Errors} from "@openzeppelin/contracts/interfaces/draft-IERC6093.sol";
import {KulupToken} from "../../src/bolum-4/KulupToken.sol";

/// Bu dosyayı DEĞİŞTİRME. Bölüm 4'ü kontrol ediyor.
contract KulupTokenTest is Test {
    KulupToken token;
    address owner = makeAddr("owner");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    function setUp() public {
        vm.prank(owner);
        token = new KulupToken();
    }

    function test_AdSembolDecimals() public view {
        assertEq(token.name(), "YTU Blockchain Token");
        assertEq(token.symbol(), "YTUB");
        assertEq(token.decimals(), 18);
    }

    function test_BaslangicArzi() public view {
        assertEq(token.totalSupply(), 1_000_000 ether, "Baslangicta 1 milyon token olmali");
        assertEq(token.balanceOf(owner), 1_000_000 ether, "Baslangic arzi deploy edene gitmeli");
        assertEq(token.owner(), owner);
    }

    function test_OwnerMintEdebilir() public {
        vm.prank(owner);
        token.mint(ayse, 500 ether);
        assertEq(token.balanceOf(ayse), 500 ether);
        assertEq(token.totalSupply(), 1_000_500 ether);
    }

    function test_YabanciMintEdemez() public {
        vm.prank(ayse);
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, ayse));
        token.mint(ayse, 1 ether);
    }

    function test_MaksArzAsilamaz() public {
        vm.startPrank(owner);
        token.mint(ayse, 9_000_000 ether); // tam 10 milyona ulaşır
        assertEq(token.totalSupply(), 10_000_000 ether);
        vm.expectRevert(abi.encodeWithSelector(KulupToken.MaksArzAsildi.selector, 10_000_000 ether + 1, 10_000_000 ether));
        token.mint(ayse, 1);
        vm.stopPrank();
    }

    function test_HerkesKendiTokeniniYakabilir() public {
        vm.prank(owner);
        assertTrue(token.transfer(ayse, 100 ether));

        vm.prank(ayse);
        token.yak(40 ether);
        assertEq(token.balanceOf(ayse), 60 ether);
        assertEq(token.totalSupply(), 1_000_000 ether - 40 ether);
    }

    function test_BakiyedenFazlasiYakilamaz() public {
        vm.prank(mehmet);
        vm.expectRevert(abi.encodeWithSelector(IERC20Errors.ERC20InsufficientBalance.selector, mehmet, 0, 1 ether));
        token.yak(1 ether);
    }

    function test_TransferCalisir() public {
        vm.prank(owner);
        assertTrue(token.transfer(mehmet, 10 ether));
        assertEq(token.balanceOf(mehmet), 10 ether);
    }

    function testFuzz_MintArzTutarli(uint256 miktar) public {
        miktar = bound(miktar, 0, 9_000_000 ether);
        vm.prank(owner);
        token.mint(ayse, miktar);
        assertEq(token.totalSupply(), 1_000_000 ether + miktar);
    }
}
