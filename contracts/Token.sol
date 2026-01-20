// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract MyToken is ERC20 {
    string public logoUrl;
    address public admin;

    constructor(string memory name, string memory symbol, string memory _logoUrl, uint256 initialSupply) ERC20(name, symbol) {
        admin = msg.sender;
        _mint(msg.sender, initialSupply);
        logoUrl = _logoUrl;
    }

    function mint(address account, uint256 amount) public  {
        require(msg.sender == admin, "Only admin can mint tokens");
        _mint(account, amount);
    }

    function getTokenMetadata() public view returns (string memory, string memory, string memory) {
        return (name(), symbol(), logoUrl);
    }
}
