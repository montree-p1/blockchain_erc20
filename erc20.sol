// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/token/ERC20/ERC20.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/token/ERC20/extensions/ERC20Pausable.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/token/ERC20/extensions/ERC20Permit.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.0.2/contracts/access/Ownable.sol";

contract MyTokenAdvanced is ERC20, ERC20Burnable, ERC20Pausable, ERC20Permit, Ownable {
    constructor()
        ERC20("TK Token", "TK")
        ERC20Permit("TK Token")
        Ownable(msg.sender) // ตั้ง owner เป็นผู้ deploy
    {
        _mint(msg.sender, 100_000_000 * 1e18); // initial supply
    }

    // ===== Owner controls =====
    function pause() external onlyOwner { _pause(); }
    function unpause() external onlyOwner { _unpause(); }
    function mint(address to, uint256 amount) external onlyOwner { _mint(to, amount); }

    // รวมพฤติกรรม pause เข้ากับ ERC20 (ตามรูปแบบของ OZ v5)
    function _update(address from, address to, uint256 value)
        internal
        override(ERC20, ERC20Pausable)
    {
        super._update(from, to, value);
    }
}
