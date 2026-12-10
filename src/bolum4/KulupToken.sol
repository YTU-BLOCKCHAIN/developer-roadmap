// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/*
    BÖLÜM 4 — KulupToken (ERC-20)
    -----------------------------
    Transfer, bakiye, allowance gibi her şeyi sıfırdan yazmıyoruz: OpenZeppelin'in
    denetlenmiş (audit'li) ERC20 kontratını miras alıyoruz. Tekerleği yeniden
    icat etmemek de bir güvenlik kuralı.

    Görevler:
      1. Token'ın adı "YTU Blockchain Token", sembolü "YTUB" olsun.
         (İpucu: ERC20("...", "...") kısmını düzelt.)
      2. Deploy eden kişiye başlangıçta 1000 token mint et.
         Dikkat: token'ın 18 ondalığı var → 1000 token = 1000 * 10**18.
      3. mint(): sadece owner çağırabilsin (Ownable'ın onlyOwner modifier'ı).
         Toplam arz MAKS_ARZ'ı geçecekse MaksArzAsildi hatası ver.

    Test etmek için:  forge test --match-path "test/bolum4/*" -vv
*/
contract KulupToken is ERC20, Ownable {
    error MaksArzAsildi(uint256 istenenToplam, uint256 maks);

    uint256 public constant MAKS_ARZ = 1_000_000 * 10 ** 18;

    constructor() ERC20("TODO", "TODO") Ownable(msg.sender) {
        // TODO 2
    }

    function mint(address alici, uint256 miktar) external {
        // TODO 3
    }
}
