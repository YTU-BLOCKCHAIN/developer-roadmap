// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/*
    BÖLÜM 4 — Alıştırma: Kulüp Token'ı (ERC-20)
    transfer, balanceOf, approve, totalSupply... hepsi OpenZeppelin'den miras
    geliyor; sıfırdan yazmıyoruz. Tekerleği yeniden icat etmemek bir güvenlik kuralı.

    - Token'ın adı "YTU Blockchain Token", sembolü "YTUB" olsun.
      (ERC20("TODO", "TODO") kısmını düzelt.)
    - constructor: deploy edene BASLANGIC_ARZI kadar token mint et.
    - mint(alici, miktar): SADECE owner (İpucu: Ownable'ın onlyOwner'ı).
      Toplam arz MAKS_ARZ'ı geçecekse MaksArzAsildi hatası.
    - yak(miktar): HERKES kendi token'ını yakabilir (arzdan siler).
      İpucu: internal _burn fonksiyonu.

    Dikkat: decimals() = 18. "1 milyon token" = 1_000_000 * 10**18.

    Test:  forge test --match-path "test/bolum-4/*"
*/
contract KulupToken is ERC20, Ownable {
    error MaksArzAsildi(uint256 istenenToplam, uint256 maksimum);

    uint256 public constant BASLANGIC_ARZI = 1_000_000 * 10 ** 18;
    uint256 public constant MAKS_ARZ = 10_000_000 * 10 ** 18;

    constructor() ERC20("TODO", "TODO") Ownable(msg.sender) {
        // TODO: deploy edene BASLANGIC_ARZI kadar mint et
    }

    function mint(address alici, uint256 miktar) external {
        revert("TODO");
    }

    function yak(uint256 miktar) external {
        revert("TODO");
    }
}
