// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {IERC721Errors} from "@openzeppelin/contracts/interfaces/draft-IERC6093.sol";
import {KulupRozeti} from "../../src/teslim/KulupRozeti.sol";

/// Bu dosyayı DEĞİŞTİRME. Teslim kontratını kontrol ediyor.
contract KulupRozetiTest is Test {
    KulupRozeti rozet;
    address sahip = makeAddr("sahip");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    event RozetVerildi(address indexed alici, uint256 indexed id, KulupRozeti.Seviye seviye);

    function setUp() public {
        vm.prank(sahip);
        rozet = new KulupRozeti();
    }

    function test_AdSembolSahip() public view {
        assertEq(rozet.name(), "YTU Blockchain Rozeti");
        assertEq(rozet.symbol(), "YTUROZET");
        assertEq(rozet.owner(), sahip);
    }

    function test_SahipRozetVerebilir() public {
        vm.expectEmit(true, true, false, true, address(rozet));
        emit RozetVerildi(ayse, 1, KulupRozeti.Seviye.Builder);

        vm.prank(sahip);
        uint256 id = rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);

        assertEq(id, 1, "Ilk rozetin id'si 1 olmali");
        assertEq(rozet.ownerOf(1), ayse);
        assertEq(rozet.balanceOf(ayse), 1);
        assertEq(rozet.toplamRozet(), 1);
        assertTrue(rozet.rozetiVar(ayse, KulupRozeti.Seviye.Builder));
        assertEq(uint256(rozet.rozetSeviyesi(1)), uint256(KulupRozeti.Seviye.Builder));
    }

    function test_IdlerSiraliArtar() public {
        vm.startPrank(sahip);
        uint256 a = rozet.rozetVer(ayse, KulupRozeti.Seviye.Caylak);
        uint256 b = rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);
        uint256 c = rozet.rozetVer(mehmet, KulupRozeti.Seviye.Caylak);
        vm.stopPrank();

        assertEq(a, 1);
        assertEq(b, 2);
        assertEq(c, 3);
        assertEq(rozet.balanceOf(ayse), 2);
    }

    function test_SahipOlmayanRozetVeremez() public {
        vm.prank(ayse);
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, ayse));
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Hacker);
    }

    function test_AyniSeviyeIkiKezVerilemez() public {
        vm.startPrank(sahip);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Caylak);
        vm.expectRevert(abi.encodeWithSelector(KulupRozeti.ZatenVar.selector, ayse, KulupRozeti.Seviye.Caylak));
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Caylak);
        vm.stopPrank();
    }

    function test_SeviyeAdlari() public view {
        assertEq(rozet.seviyeAdi(KulupRozeti.Seviye.Caylak), "caylak");
        assertEq(rozet.seviyeAdi(KulupRozeti.Seviye.Builder), "builder");
        assertEq(rozet.seviyeAdi(KulupRozeti.Seviye.Hacker), "hacker");
    }

    function test_TokenURI_SeviyeyeGore() public {
        vm.startPrank(sahip);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Caylak);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Hacker);
        vm.stopPrank();

        string memory kok = rozet.METADATA_URI();
        assertEq(rozet.tokenURI(1), string.concat(kok, "caylak.json"));
        assertEq(rozet.tokenURI(2), string.concat(kok, "builder.json"));
        assertEq(rozet.tokenURI(3), string.concat(kok, "hacker.json"));
    }

    function test_OlmayanRozetinURIsiYok() public {
        vm.expectRevert(abi.encodeWithSelector(IERC721Errors.ERC721NonexistentToken.selector, 99));
        rozet.tokenURI(99);
    }

    function test_Soulbound_TransferFromYasak() public {
        vm.prank(sahip);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);

        vm.prank(ayse);
        vm.expectRevert(KulupRozeti.TransferEdilemez.selector);
        rozet.transferFrom(ayse, mehmet, 1);
    }

    function test_Soulbound_SafeTransferYasak() public {
        vm.prank(sahip);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);

        vm.prank(ayse);
        vm.expectRevert(KulupRozeti.TransferEdilemez.selector);
        rozet.safeTransferFrom(ayse, mehmet, 1);
    }

    function test_Soulbound_OnayliKisiDeTransferEdemez() public {
        vm.prank(sahip);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);

        vm.prank(ayse);
        rozet.approve(mehmet, 1);

        vm.prank(mehmet);
        vm.expectRevert(KulupRozeti.TransferEdilemez.selector);
        rozet.transferFrom(ayse, mehmet, 1);
    }
}
