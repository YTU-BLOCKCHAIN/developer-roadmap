// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {KulupToken} from "../../src/bolum4/KulupToken.sol";

/// Bu dosyayı DEĞİŞTİRME. Testler senin kontratını kontrol ediyor.
contract KulupTokenTest is Test {
    KulupToken token;
    address sahip = makeAddr("sahip");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    function setUp() public {
        vm.prank(sahip);
        token = new KulupToken();
    }

    function test_AdVeSembol() public view {
        assertEq(token.name(), "YTU Blockchain Token");
        assertEq(token.symbol(), "YTUB");
        assertEq(token.decimals(), 18);
    }

    function test_BaslangictaSahibe1000Token() public view {
        assertEq(token.balanceOf(sahip), 1000 ether, "Sahibe 1000 * 10**18 mint edilmeli");
        assertEq(token.totalSupply(), 1000 ether);
        assertEq(token.owner(), sahip);
    }

    function test_SahipMintEdebilir() public {
        vm.prank(sahip);
        token.mint(ayse, 50 ether);
        assertEq(token.balanceOf(ayse), 50 ether);
        assertEq(token.totalSupply(), 1050 ether);
    }

    function test_SahipOlmayanMintEdemez() public {
        vm.prank(ayse);
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, ayse));
        token.mint(ayse, 1 ether);
    }

    function test_MaksArzAsilamaz() public {
        uint256 kalan = token.MAKS_ARZ() - token.totalSupply();

        vm.startPrank(sahip);
        token.mint(ayse, kalan); // tam sınıra kadar olur

        vm.expectRevert(
            abi.encodeWithSelector(KulupToken.MaksArzAsildi.selector, token.MAKS_ARZ() + 1, token.MAKS_ARZ())
        );
        token.mint(ayse, 1);
        vm.stopPrank();
    }

    function test_TransferCalisir() public {
        vm.prank(sahip);
        assertTrue(token.transfer(mehmet, 10 ether));
        assertEq(token.balanceOf(mehmet), 10 ether);
        assertEq(token.balanceOf(sahip), 990 ether);
    }

    function testFuzz_MintSonrasiArzTutarli(uint256 miktar) public {
        miktar = bound(miktar, 0, token.MAKS_ARZ() - token.totalSupply());
        vm.prank(sahip);
        token.mint(ayse, miktar);
        assertEq(token.totalSupply(), 1000 ether + miktar);
    }
}
