// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// Step 3'te yazdığın KulupRozeti'nin, Step 5'te kullandığımız kısmı.
/// Seviye numaraları: 0 = Çaylak, 1 = Builder, 2 = Hacker (enum'lar ABI'de uint8).
interface IKulupRozeti {
    function balanceOf(address sahip) external view returns (uint256);
    function rozetiVar(address kisi, uint8 seviye) external view returns (bool);
}
