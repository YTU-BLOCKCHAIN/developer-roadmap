// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {ImzaliYoklama} from "../../src/yol-b/ImzaliYoklama.sol";

contract ImzaliYoklamaTest is Test {
    ImzaliYoklama yoklama;
    address owner;
    uint256 ownerKey;
    address ali = makeAddr("ali");
    address mallory = makeAddr("mallory");
    uint256 id;

    // setUp etkinlikOlustur kullanıyor: önce onu yaz, yoksa bütün testler setUp'ta düşer.
    function setUp() public {
        (owner, ownerKey) = makeAddrAndKey("owner");
        vm.startPrank(owner);
        yoklama = new ImzaliYoklama();
        id = yoklama.etkinlikOlustur("Solidity Atolyesi", uint64(block.timestamp + 3 hours));
        vm.stopPrank();
    }

    function _imzala(uint256 key, uint256 etkinlikId, address katilimci) internal view returns (bytes memory) {
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(key, yoklama.yoklamaOzeti(etkinlikId, katilimci));
        return abi.encodePacked(r, s, v);
    }

    function test_EtkinlikOlustur() public view {
        (string memory ad, uint64 bitis, uint256 sayi) = yoklama.etkinlikler(id);
        assertEq(ad, "Solidity Atolyesi");
        assertEq(bitis, block.timestamp + 3 hours);
        assertEq(sayi, 0);
        assertEq(yoklama.etkinlikSayisi(), 1);
    }

    function test_SadeceOwnerOlusturur() public {
        vm.prank(ali);
        vm.expectRevert(ImzaliYoklama.SadeceOwner.selector);
        yoklama.etkinlikOlustur("X", uint64(block.timestamp + 1 hours));
    }

    function test_GecmisBitisReddedilir() public {
        vm.prank(owner);
        vm.expectRevert(ImzaliYoklama.GecersizBitis.selector);
        yoklama.etkinlikOlustur("X", uint64(block.timestamp));
    }

    function test_OzetEIP712() public view {
        bytes32 domain = keccak256(
            abi.encode(
                keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"),
                keccak256("ImzaliYoklama"),
                keccak256("1"),
                block.chainid,
                address(yoklama)
            )
        );
        bytes32 yapi = keccak256(abi.encode(keccak256("Yoklama(uint256 etkinlikId,address katilimci)"), id, ali));
        assertEq(yoklama.yoklamaOzeti(id, ali), keccak256(abi.encodePacked("\x19\x01", domain, yapi)));
    }

    function test_OwnerImzasiylaYoklama() public {
        bytes memory imza = _imzala(ownerKey, id, ali);
        vm.expectEmit(true, true, false, false);
        emit ImzaliYoklama.YoklamaVerildi(id, ali);
        vm.prank(ali);
        yoklama.yoklamaVer(id, imza);
        assertTrue(yoklama.katildiMi(id, ali));
        (,, uint256 sayi) = yoklama.etkinlikler(id);
        assertEq(sayi, 1);
    }

    function test_ImzaKopyalanamaz() public {
        // Ali'nin imzası mempool'da göründü; Mallory aynı imzayla yoklama veremez.
        bytes memory imza = _imzala(ownerKey, id, ali);
        vm.prank(mallory);
        vm.expectRevert(ImzaliYoklama.GecersizImza.selector);
        yoklama.yoklamaVer(id, imza);
    }

    function test_BaskaEtkinliginImzasiGecmez() public {
        vm.prank(owner);
        uint256 id2 = yoklama.etkinlikOlustur("Hackathon", uint64(block.timestamp + 1 days));
        bytes memory imza = _imzala(ownerKey, id, ali);
        vm.prank(ali);
        vm.expectRevert(ImzaliYoklama.GecersizImza.selector);
        yoklama.yoklamaVer(id2, imza);
    }

    function test_OwnerOlmayanImzaGecmez() public {
        (, uint256 sahteKey) = makeAddrAndKey("sahte");
        bytes memory imza = _imzala(sahteKey, id, ali);
        vm.prank(ali);
        vm.expectRevert(ImzaliYoklama.GecersizImza.selector);
        yoklama.yoklamaVer(id, imza);
    }

    function test_BozukImzaGecmez() public {
        vm.prank(ali);
        vm.expectRevert(ImzaliYoklama.GecersizImza.selector);
        yoklama.yoklamaVer(id, hex"1234");
    }

    function test_IkiKezYoklamaYok() public {
        bytes memory imza = _imzala(ownerKey, id, ali);
        vm.startPrank(ali);
        yoklama.yoklamaVer(id, imza);
        vm.expectRevert(ImzaliYoklama.ZatenKatildin.selector);
        yoklama.yoklamaVer(id, imza);
        vm.stopPrank();
    }

    function test_OlmayanEtkinlik() public {
        vm.prank(ali);
        vm.expectRevert(ImzaliYoklama.EtkinlikYok.selector);
        yoklama.yoklamaVer(99, "");
    }

    function test_BitisAnindaKapali() public {
        bytes memory imza = _imzala(ownerKey, id, ali);
        skip(3 hours);
        vm.prank(ali);
        vm.expectRevert(ImzaliYoklama.YoklamaKapandi.selector);
        yoklama.yoklamaVer(id, imza);
    }

    function testFuzz_SadeceImzalananKisi(address kisi) public {
        vm.assume(kisi != ali && kisi != address(0));
        bytes memory imza = _imzala(ownerKey, id, ali);
        vm.prank(kisi);
        vm.expectRevert(ImzaliYoklama.GecersizImza.selector);
        yoklama.yoklamaVer(id, imza);
    }
}
