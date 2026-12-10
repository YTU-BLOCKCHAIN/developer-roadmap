// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";

/*
    STEP 3 TESLİMİ — Kulüp Rozeti (soulbound ERC-721)
    Developer Roadmap seviyelerini temsil eden, kulübün simli logosunu taşıyan,
    TRANSFER EDİLEMEYEN bir rozet NFT'si. Detaylar: Notion 3.7.

    Seviyeler (enum değeri):  Caylak = 0,  Builder = 1,  Hacker = 2

    Kurallar:
      - Rozetleri SADECE owner verebilir.
      - Bir kişiye AYNI seviyeden iki rozet verilemez: ZatenVar(alici, seviye).
      - Token id'leri 1'den başlar: ilk rozet 1, ikincisi 2...
      - Soulbound: mint ve burn serbest, TRANSFER yasak: TransferEdilemez().
      - tokenURI(id) = METADATA_URI + <seviye numarası> + ".json"
        Örn. Builder rozeti → ".../nft/metadata/1.json"

    Doldurman gereken üç fonksiyon:
      1. rozetVer  → kontrolleri yap, kayıtları güncelle, NFT'yi bas (_safeMint),
                     RozetVerildi event'ini yayınla, yeni id'yi döndür.
                     Sıra önemli: _safeMint alıcı bir kontratsa onu çağırır.
                     3.3'teki Checks-Effects-Interactions kuralını hatırla.
      2. tokenURI  → olmayan id için hata ver (İpucu: _requireOwned(id)),
                     varsa seviyeye göre metadata linkini döndür.
                     İpucu: Strings.toString(sayi), string.concat(a, b, c)
      3. _update   → mint (from == 0) ve burn (to == 0) serbest,
                     transfer ise TransferEdilemez. İpucu: from = _ownerOf(tokenId)

    Test:  forge test --match-path "test/teslim/*"
*/
contract KulupRozeti is ERC721, Ownable {
    enum Seviye {
        Caylak,
        Builder,
        Hacker
    }

    error TransferEdilemez();
    error ZatenVar(address alici, Seviye seviye);

    event RozetVerildi(address indexed alici, uint256 indexed tokenId, Seviye seviye);

    string public constant METADATA_URI =
        "https://raw.githubusercontent.com/YTU-BLOCKCHAIN/developer-roadmap/main/nft/metadata/";

    uint256 public toplamRozet; // verilen rozet sayısı = son verilen id
    mapping(uint256 => Seviye) public rozetSeviyesi; // tokenId => seviye
    mapping(address => mapping(Seviye => bool)) public rozetiVar; // kişi => seviye => var mı

    constructor() ERC721("YTU Blockchain Rozeti", "YTUROZET") Ownable(msg.sender) {}

    function rozetVer(address alici, Seviye seviye) external returns (uint256 tokenId) {
        revert("TODO");
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        revert("TODO");
    }

    function _update(address to, uint256 tokenId, address auth) internal override returns (address) {
        revert("TODO");
    }
}
