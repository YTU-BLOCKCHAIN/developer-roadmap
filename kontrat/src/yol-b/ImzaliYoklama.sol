// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {EIP712} from "@openzeppelin/contracts/utils/cryptography/EIP712.sol";
import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

/*
    YOL B — Protokol ve Güvenlik (Notion 6.2) — İmzalı Yoklama
    ----------------------------------------------------------
    Step 5.4'teki açığın çözümü: yoklama kodu mempool'da göründüğü için herkes
    kopyalayabiliyordu. Burada kod yok. Etkinlikte owner, gelen her kişi için
    zincir DIŞINDA bir EIP-712 imzası üretir (ör. QR kod). Kişi bu imzayla
    yoklama verir. İmza katılımcının ADRESİNİ içerdiği için başkası kullanamaz.

    İMZALANAN VERİ (EIP-712)
      domain:  name "ImzaliYoklama", version "1" (constructor'da hazır)
      type:    Yoklama(uint256 etkinlikId,address katilimci)

    etkinlikOlustur(ad, bitis) → id (1'den başlar)
      - sadece owner: SadeceOwner · bitis <= şimdi ise GecersizBitis · EtkinlikOlusturuldu

    yoklamaOzeti(etkinlikId, katilimci) → bytes32
      - owner'ın imzalayacağı EIP-712 özeti. İpucu: _hashTypedDataV4(keccak256(abi.encode(YOKLAMA_TYPEHASH, ...)))

    yoklamaVer(id, imza)
      - etkinlik yoksa EtkinlikYok · bitis geldiyse YoklamaKapandi · zaten katıldıysa ZatenKatildin
      - imzadan çıkan adres owner değilse ya da imza bozuksa GecersizImza
        (İpucu: ECDSA.recover bozuk imzada kendi hatasıyla revert eder; ECDSA.tryRecover'a bak)
      - katildiMi'yi işaretle, katilimciSayisi'ni artır, YoklamaVerildi

    Test:  forge test --match-path 'test/yol-b/*' -vv
*/
contract ImzaliYoklama is EIP712 {
    error SadeceOwner();
    error GecersizBitis();
    error EtkinlikYok();
    error YoklamaKapandi();
    error GecersizImza();
    error ZatenKatildin();

    event EtkinlikOlusturuldu(uint256 indexed id, string ad, uint64 bitis);
    event YoklamaVerildi(uint256 indexed id, address indexed katilimci);

    bytes32 public constant YOKLAMA_TYPEHASH = keccak256("Yoklama(uint256 etkinlikId,address katilimci)");

    struct Etkinlik {
        string ad;
        uint64 bitis;
        uint256 katilimciSayisi;
    }

    address public immutable owner;
    uint256 public etkinlikSayisi;
    mapping(uint256 => Etkinlik) public etkinlikler;
    mapping(uint256 => mapping(address => bool)) public katildiMi;

    constructor() EIP712("ImzaliYoklama", "1") {
        owner = msg.sender;
    }

    function etkinlikOlustur(string calldata ad, uint64 bitis) external returns (uint256 id) {
        revert("TODO");
    }

    function yoklamaOzeti(uint256 etkinlikId, address katilimci) public view returns (bytes32) {
        revert("TODO");
    }

    function yoklamaVer(uint256 id, bytes calldata imza) external {
        revert("TODO");
    }
}
