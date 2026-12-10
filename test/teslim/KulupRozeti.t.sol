// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {IERC721Receiver} from "@openzeppelin/contracts/token/ERC721/IERC721Receiver.sol";
import {IERC721Errors} from "@openzeppelin/contracts/interfaces/draft-IERC6093.sol";
import {KulupRozeti} from "../../src/teslim/KulupRozeti.sol";

/// Rozeti kabul eden bir kontrat. _safeMint onu çağırdığı anda kontratın
/// kayıtları güncellemiş olup olmadığına bakar (Checks-Effects-Interactions).
contract RozetAlanKontrat is IERC721Receiver {
    KulupRozeti public rozet;
    bool public cagrildi;
    bool public kayitHazirdi;

    constructor(KulupRozeti _rozet) {
        rozet = _rozet;
    }

    function onERC721Received(address, address, uint256 tokenId, bytes calldata) external returns (bytes4) {
        cagrildi = true;
        kayitHazirdi = rozet.rozetiVar(address(this), KulupRozeti.Seviye.Builder) && rozet.toplamRozet() == tokenId
            && rozet.rozetSeviyesi(tokenId) == KulupRozeti.Seviye.Builder;
        return IERC721Receiver.onERC721Received.selector;
    }
}

/// Bu dosyayı DEĞİŞTİRME. Teslim kontratını kontrol ediyor.
contract KulupRozetiTest is Test {
    KulupRozeti rozet;
    address owner = makeAddr("owner");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    event RozetVerildi(address indexed alici, uint256 indexed tokenId, KulupRozeti.Seviye seviye);

    function setUp() public {
        vm.prank(owner);
        rozet = new KulupRozeti();
    }

    function test_AdSembolOwner() public view {
        assertEq(rozet.name(), "YTU Blockchain Rozeti");
        assertEq(rozet.symbol(), "YTUROZET");
        assertEq(rozet.owner(), owner);
    }

    function test_OwnerRozetVerebilir() public {
        vm.expectEmit(true, true, false, true, address(rozet));
        emit RozetVerildi(ayse, 1, KulupRozeti.Seviye.Builder);

        vm.prank(owner);
        uint256 id = rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);

        assertEq(id, 1, "Ilk rozetin id'si 1 olmali");
        assertEq(rozet.ownerOf(1), ayse);
        assertEq(rozet.balanceOf(ayse), 1);
        assertEq(rozet.toplamRozet(), 1);
        assertTrue(rozet.rozetiVar(ayse, KulupRozeti.Seviye.Builder));
        assertEq(uint256(rozet.rozetSeviyesi(1)), 1);
    }

    function test_IdlerSiraliArtar() public {
        vm.startPrank(owner);
        assertEq(rozet.rozetVer(ayse, KulupRozeti.Seviye.Caylak), 1);
        assertEq(rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder), 2);
        assertEq(rozet.rozetVer(mehmet, KulupRozeti.Seviye.Caylak), 3);
        vm.stopPrank();
        assertEq(rozet.balanceOf(ayse), 2);
    }

    function test_YabanciRozetVeremez() public {
        vm.prank(ayse);
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, ayse));
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Hacker);
    }

    function test_AyniSeviyeIkiKezVerilemez() public {
        vm.startPrank(owner);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);
        vm.expectRevert(abi.encodeWithSelector(KulupRozeti.ZatenVar.selector, ayse, KulupRozeti.Seviye.Builder));
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);
        vm.stopPrank();
    }

    function test_TokenURI_SeviyeNumarasi() public {
        vm.startPrank(owner);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Caylak);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Hacker);
        vm.stopPrank();

        string memory kok = rozet.METADATA_URI();
        assertEq(rozet.tokenURI(1), string.concat(kok, "0.json"));
        assertEq(rozet.tokenURI(2), string.concat(kok, "1.json"));
        assertEq(rozet.tokenURI(3), string.concat(kok, "2.json"));
    }

    function test_OlmayanRozetinURIsiYok() public {
        vm.expectRevert(abi.encodeWithSelector(IERC721Errors.ERC721NonexistentToken.selector, 99));
        rozet.tokenURI(99);
    }

    function test_Soulbound_TransferFrom() public {
        vm.prank(owner);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);
        vm.prank(ayse);
        vm.expectRevert(KulupRozeti.TransferEdilemez.selector);
        rozet.transferFrom(ayse, mehmet, 1);
    }

    function test_Soulbound_SafeTransferFrom() public {
        vm.prank(owner);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);
        vm.prank(ayse);
        vm.expectRevert(KulupRozeti.TransferEdilemez.selector);
        rozet.safeTransferFrom(ayse, mehmet, 1);
    }

    function test_Soulbound_OnayliKisiDeTasiyamaz() public {
        vm.prank(owner);
        rozet.rozetVer(ayse, KulupRozeti.Seviye.Builder);
        vm.prank(ayse);
        rozet.approve(mehmet, 1);
        vm.prank(mehmet);
        vm.expectRevert(KulupRozeti.TransferEdilemez.selector);
        rozet.transferFrom(ayse, mehmet, 1);
    }

    function test_KayitlarSafeMinttenOnceGuncellenir() public {
        RozetAlanKontrat alan = new RozetAlanKontrat(rozet);
        vm.prank(owner);
        rozet.rozetVer(address(alan), KulupRozeti.Seviye.Builder);
        assertTrue(alan.cagrildi(), "_safeMint kullanilmamis");
        assertTrue(alan.kayitHazirdi(), "Kayitlar _safeMint'ten ONCE guncellenmeli (Checks-Effects-Interactions)");
    }
}
