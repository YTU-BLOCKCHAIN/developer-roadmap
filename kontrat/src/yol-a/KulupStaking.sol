// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

/*
    YOL A — DeFi (Notion 6.2) — Kulüp Staking
    -----------------------------------------
    Üyeler KulupToken'larını (Step 3) kilitler, kilitli kaldıkça ödül biriktirir.
    DeFi'deki staking / farming kontratlarının en sade hali.

    ÖDÜL FORMÜLÜ (kişi başına, doğrusal)
      bekleyenOdul = biriken + stake * gecenSure * ODUL_ORANI / 1e18
      gecenSure = block.timestamp - sonGuncelleme[kisi]

    EN ÖNEMLİ KURAL: Bir kişinin stake'i değişmeden ÖNCE o ana kadarki ödülü
    `biriken`e yazılmalı ve `sonGuncelleme` şimdiye çekilmeli (_guncelle).
    Unutursan ya ödül kaybolur ya da yeni stake geçmişe dönük ödül kazanır.

    stake(miktar)   miktar 0 ise SifirMiktar · _guncelle · stake'i artır · Stakelendi · token'ı çek (safeTransferFrom)
    cek(miktar)     0 ise SifirMiktar · stake'ten fazlaysa YetersizStake · _guncelle · azalt · Cekildi · token'ı gönder
    odulTopla()     _guncelle · biriken 0 ise OdulYok · odulHavuzu'ndan fazlaysa OdulHavuzuYetersiz
                    · biriken'i sıfırla, havuzdan düş · OdulToplandi · gönder. Stake yerinde kalır.
    odulYatir(m)    sadece owner (SadeceOwner) · 0 ise SifirMiktar · odulHavuzu'na ekle · OdulYatirildi · token'ı çek

    Ödüller SADECE odulHavuzu'ndan ödenir; kimsenin stake'i ödül olarak dağıtılamaz.
    Checks-Effects-Interactions: token transferi her fonksiyonun EN SONUNDA.

    Test:  forge test --match-path 'test/yol-a/*' -vv
*/
contract KulupStaking {
    using SafeERC20 for IERC20;

    error SadeceOwner();
    error SifirMiktar();
    error YetersizStake();
    error OdulYok();
    error OdulHavuzuYetersiz();

    event Stakelendi(address indexed kisi, uint256 miktar);
    event Cekildi(address indexed kisi, uint256 miktar);
    event OdulToplandi(address indexed kisi, uint256 miktar);
    event OdulYatirildi(uint256 miktar);

    uint256 public constant ODUL_ORANI = 1e12; // token başına saniyede 1e12 wei ödül (~%3,15 / yıl)

    IERC20 public immutable token;
    address public immutable owner;

    uint256 public toplamStake;
    uint256 public odulHavuzu;
    mapping(address => uint256) public stakeler;
    mapping(address => uint256) public biriken;
    mapping(address => uint256) public sonGuncelleme;

    constructor(IERC20 _token) {
        token = _token;
        owner = msg.sender;
    }

    function bekleyenOdul(address kisi) public view returns (uint256) {
        revert("TODO");
    }

    function _guncelle(address kisi) internal {
        revert("TODO");
    }

    function stake(uint256 miktar) external {
        revert("TODO");
    }

    function cek(uint256 miktar) external {
        revert("TODO");
    }

    function odulTopla() external {
        revert("TODO");
    }

    function odulYatir(uint256 miktar) external {
        revert("TODO");
    }
}
