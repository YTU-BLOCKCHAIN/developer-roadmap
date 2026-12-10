// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/*
    TESLİM — Kulüp Rozeti (ERC-721, soulbound)
    ------------------------------------------
    Roadmap seviyelerini temsil eden bir rozet NFT'si: 🌱 Çaylak, 🔨 Builder, ⚡ Hacker.
    Görsel: YTU Blockchain simli logosu (developer-roadmap reposundaki nft/ klasörü).

    Kurallar:
      - Rozeti SADECE owner verebilir (rozetVer).
      - Her rozet sırayla id alır: 1, 2, 3...
      - Bir kişiye AYNI seviyeden ikinci rozet verilemez (ZatenVar hatası).
      - Rozet TRANSFER EDİLEMEZ (soulbound). Mint serbest, transfer yasak.
      - tokenURI(id), rozetin seviyesine göre metadata linkini döndürür:
          METADATA_URI + "caylak.json" / "builder.json" / "hacker.json"

    Görevler:
      1. rozetVer(alici, seviye): onlyOwner, ZatenVar kontrolü, yeni id ile
         _safeMint, seviyeyi kaydet, RozetVerildi event'i, id'yi döndür.
      2. seviyeAdi(seviye): "caylak", "builder", "hacker" döndüren pure fonksiyon.
      3. tokenURI(id): olmayan id için hata (İpucu: _requireOwned(id)),
         varsa METADATA_URI + seviyeAdi + ".json".
      4. _update(): from ve to ikisi de sıfır adres DEĞİLSE bu bir transferdir;
         TransferEdilemez hatası ver. (İpucu: from = _ownerOf(tokenId))

    Test:    forge test --match-path "test/teslim/*" -vv
    Deploy:  Notion'daki 3.7 sayfasına bak (script/RozetDeploy.s.sol).
*/
contract KulupRozeti is ERC721, Ownable {
    enum Seviye {
        Caylak,
        Builder,
        Hacker
    }

    error TransferEdilemez();
    error ZatenVar(address alici, Seviye seviye);

    event RozetVerildi(address indexed alici, uint256 indexed id, Seviye seviye);

    string public constant METADATA_URI =
        "https://raw.githubusercontent.com/YTU-BLOCKCHAIN/developer-roadmap/main/nft/metadata/";

    uint256 public toplamRozet; // verilen rozet sayısı; son verilen id'ye eşittir
    mapping(uint256 => Seviye) public rozetSeviyesi; // id => seviye
    mapping(address => mapping(Seviye => bool)) public rozetiVar; // kişi => seviye => var mı

    constructor() ERC721("YTU Blockchain Rozeti", "YTUROZET") Ownable(msg.sender) {}

    function rozetVer(address alici, Seviye seviye) external returns (uint256 id) {
        // TODO 1
    }

    function seviyeAdi(Seviye seviye) public pure returns (string memory) {
        // TODO 2
    }

    function tokenURI(uint256 id) public view override returns (string memory) {
        // TODO 3
    }

    function _update(address to, uint256 tokenId, address auth) internal override returns (address) {
        // TODO 4: transferleri engelle
        return super._update(to, tokenId, auth);
    }
}
