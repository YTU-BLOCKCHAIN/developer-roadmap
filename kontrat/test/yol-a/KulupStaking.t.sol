// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {KulupStaking} from "../../src/yol-a/KulupStaking.sol";
import {KulupTokenMock} from "../mocks/KulupTokenMock.sol";

contract KulupStakingTest is Test {
    KulupStaking staking;
    KulupTokenMock token;
    address owner = makeAddr("owner");
    address ali = makeAddr("ali");
    address ayse = makeAddr("ayse");

    uint256 constant ORAN = 1e12;

    // setUp odulYatir kullanıyor: önce odulYatir'ı yaz, yoksa bütün testler setUp'ta düşer.
    function setUp() public {
        token = new KulupTokenMock();
        vm.prank(owner);
        staking = new KulupStaking(token);
        token.mint(ali, 1000 ether);
        token.mint(ayse, 1000 ether);
        token.mint(owner, 1000 ether);
        vm.prank(ali);
        token.approve(address(staking), type(uint256).max);
        vm.prank(ayse);
        token.approve(address(staking), type(uint256).max);
        vm.startPrank(owner);
        token.approve(address(staking), type(uint256).max);
        staking.odulYatir(100 ether);
        vm.stopPrank();
    }

    function test_Stake() public {
        vm.prank(ali);
        staking.stake(10 ether);
        assertEq(staking.stakeler(ali), 10 ether);
        assertEq(staking.toplamStake(), 10 ether);
        assertEq(token.balanceOf(address(staking)), 110 ether);
    }

    function test_SifirStakeYok() public {
        vm.prank(ali);
        vm.expectRevert(KulupStaking.SifirMiktar.selector);
        staking.stake(0);
    }

    function test_OdulZamanlaBirikir() public {
        vm.prank(ali);
        staking.stake(10 ether);
        skip(1 days);
        assertEq(staking.bekleyenOdul(ali), (10 ether * 1 days * ORAN) / 1e18);
    }

    function test_EkStakeOncekiOdulu_Korur() public {
        // 1 gün 10 token, sonra 1 gün 30 token: ödül iki dönemin toplamı olmalı
        vm.startPrank(ali);
        staking.stake(10 ether);
        skip(1 days);
        staking.stake(20 ether);
        skip(1 days);
        vm.stopPrank();
        uint256 beklenen = (10 ether * 1 days * ORAN + 30 ether * 1 days * ORAN) / 1e18;
        assertApproxEqAbs(staking.bekleyenOdul(ali), beklenen, 1);
    }

    function test_CekStakeKucultur() public {
        vm.startPrank(ali);
        staking.stake(10 ether);
        staking.cek(4 ether);
        vm.stopPrank();
        assertEq(staking.stakeler(ali), 6 ether);
        assertEq(staking.toplamStake(), 6 ether);
        assertEq(token.balanceOf(ali), 994 ether);
    }

    function test_FazlaCekilemez() public {
        vm.startPrank(ali);
        staking.stake(10 ether);
        vm.expectRevert(KulupStaking.YetersizStake.selector);
        staking.cek(11 ether);
        vm.stopPrank();
    }

    function test_CekinceBirikenOdulKaybolmaz() public {
        vm.startPrank(ali);
        staking.stake(10 ether);
        skip(1 days);
        staking.cek(10 ether);
        skip(1 days); // stake yokken ödül artmamalı
        vm.stopPrank();
        assertEq(staking.bekleyenOdul(ali), (10 ether * 1 days * ORAN) / 1e18);
    }

    function test_OdulTopla() public {
        vm.prank(ali);
        staking.stake(10 ether);
        skip(10 days);
        uint256 odul = staking.bekleyenOdul(ali);
        vm.prank(ali);
        staking.odulTopla();
        assertEq(token.balanceOf(ali), 990 ether + odul);
        assertEq(staking.bekleyenOdul(ali), 0);
        assertEq(staking.odulHavuzu(), 100 ether - odul);
        assertEq(staking.stakeler(ali), 10 ether); // stake yerinde kalır
    }

    function test_OdulYoksaToplanamaz() public {
        vm.prank(ali);
        vm.expectRevert(KulupStaking.OdulYok.selector);
        staking.odulTopla();
    }

    function test_StakeOdulHavuzunaDokunmaz() public {
        // Havuzda 100 token ödül var. Ali'nin ödülü havuzu aşarsa,
        // başkalarının STAKE'inden ödeme yapılmamalı.
        vm.prank(ayse);
        staking.stake(500 ether);
        vm.prank(ali);
        staking.stake(500 ether);
        skip(10 * 365 days);
        vm.prank(ali);
        vm.expectRevert(KulupStaking.OdulHavuzuYetersiz.selector);
        staking.odulTopla();
    }

    function test_SadeceOwnerOdulYatirir() public {
        vm.prank(ali);
        vm.expectRevert(KulupStaking.SadeceOwner.selector);
        staking.odulYatir(1 ether);
    }

    function test_IkiKisiBagimsiz() public {
        vm.prank(ali);
        staking.stake(10 ether);
        skip(1 days);
        vm.prank(ayse);
        staking.stake(10 ether);
        skip(1 days);
        assertEq(staking.bekleyenOdul(ali), (10 ether * 2 days * ORAN) / 1e18);
        assertEq(staking.bekleyenOdul(ayse), (10 ether * 1 days * ORAN) / 1e18);
    }

    function testFuzz_StakeCekBakiyeKorunur(uint96 miktar, uint96 cekilen) public {
        uint256 m = bound(miktar, 1, 1000 ether);
        uint256 c = bound(cekilen, 1, m);
        vm.startPrank(ali);
        staking.stake(m);
        staking.cek(c);
        vm.stopPrank();
        assertEq(token.balanceOf(ali), 1000 ether - m + c);
        assertEq(staking.toplamStake(), m - c);
    }
}
