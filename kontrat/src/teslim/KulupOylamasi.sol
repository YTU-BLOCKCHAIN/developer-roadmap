// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {IKulupRozeti} from "../IKulupRozeti.sol";

/*
    STEP 5 TESLİMİ (Notion 5.7) — Kulüp Oylaması
    ---------------------------------------------
    Kulüp kararlarını zincirde oylayan bir kontrat. Oy hakkı Step 3'teki
    Kulüp Rozeti'nden geliyor: rozetin ne kadar yüksekse oyun o kadar ağır.
    Bu kontratı AI ile yazıyorsun; ama her satırını açıklayabilmelisin.

    OY AĞIRLIĞI (oyAgirligi)
      Kişinin EN YÜKSEK rozetine göre:  Hacker (2) → 3 · Builder (1) → 2 · Çaylak (0) → 1 · rozet yok → 0
      İpucu: rozet.rozetiVar(kisi, 2) ...

    onergeOlustur(baslik, sure) → önerge id (1'den başlar)
      - Sadece Builder ve üstü önerge açabilir (oy ağırlığı >= 2): YetkiYok
      - Boş başlık olmaz: BosBaslik
      - sure 1 saat ile 30 gün arasında olmalı (ikisi de dahil): GecersizSure
      - bitis = block.timestamp + sure
      - OnergeOlusturuldu(id, olusturan, baslik, bitis)

    oyVer(id, evet)
      - Önerge yoksa OnergeYok
      - bitis geldiyse OylamaBitti (block.timestamp >= bitis)
      - Oy ağırlığı 0 ise OyHakkiYok
      - Aynı kişi aynı önergeye iki kez oy veremez: ZatenOyVerdin
      - Ağırlığı evetOy ya da hayirOy'a ekle
      - OyVerildi(id, secmen, evet, agirlik)

    sonuc(id) → Durum
      - Önerge yoksa OnergeYok
      - bitis gelmediyse Devam
      - evetOy > hayirOy ise Kabul, değilse (eşitlik dahil) Red

    Test:    forge test --match-path "test/teslim/*" -vv
    Deploy:  Notion 5.7 (script/OylamaDeploy.s.sol)
*/
contract KulupOylamasi {
    enum Durum {
        Devam,
        Kabul,
        Red
    }

    struct Onerge {
        string baslik;
        address olusturan;
        uint64 bitis;
        uint256 evetOy;
        uint256 hayirOy;
    }

    error YetkiYok();
    error BosBaslik();
    error GecersizSure();
    error OnergeYok();
    error OylamaBitti();
    error OyHakkiYok();
    error ZatenOyVerdin();

    event OnergeOlusturuldu(uint256 indexed id, address indexed olusturan, string baslik, uint64 bitis);
    event OyVerildi(uint256 indexed id, address indexed secmen, bool evet, uint256 agirlik);

    uint64 public constant MIN_SURE = 1 hours;
    uint64 public constant MAKS_SURE = 30 days;

    IKulupRozeti public immutable rozet;
    uint256 public onergeSayisi;
    mapping(uint256 => Onerge) public onergeler;
    mapping(uint256 => mapping(address => bool)) public oyVerdiMi;

    constructor(IKulupRozeti _rozet) {
        rozet = _rozet;
    }

    function oyAgirligi(address kisi) public view returns (uint256) {
        revert("TODO");
    }

    function onergeOlustur(string calldata baslik, uint64 sure) external returns (uint256 id) {
        revert("TODO");
    }

    function oyVer(uint256 id, bool evet) external {
        revert("TODO");
    }

    function sonuc(uint256 id) external view returns (Durum) {
        revert("TODO");
    }
}
