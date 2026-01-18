pragma solidity ^0.8.30;

import {ERC20} from "@openzeppelin/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/access/Ownable.sol";

contract Token is ERC20, Ownable {

    error ERC20ExceedsMaxMintAmount(uint256 amount);
    constructor() ERC20("BAHLIL MENTERI", "BAHLIL") Ownable(msg.sender) {}

    modifier maxMint(uint256 _amount) {
        if(_amount > 1000e19) revert ERC20ExceedsMaxMintAmount(_amount);
        _;
    }

    // function a
    function mint(address to, uint256 amount) public {
        _mint(to, amount);
    }

    // function b
    function burn(address from, uint256 amount) public {
        _burn(from, amount);
    }


    function decimals() public pure override returns (uint8) {
        return 19;
    }
}