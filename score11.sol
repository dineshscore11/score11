// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract Score11Token is ERC20, Ownable {
    
    constructor() ERC20("Score11", "SCR") Ownable(msg.sender) {
        _mint(msg.sender, 100_000_000 * 10**decimals());
    }
    
    function withdrawStuckTokens(
        address _token,
        uint256 _amount
    ) external onlyOwner {
        require(_token != address(0), "Invalid token address");
        require(_amount > 0, "Amount must be greater than 0");
        
        IERC20 token = IERC20(_token);
        uint256 contractBalance = token.balanceOf(address(this));
        
        require(contractBalance >= _amount, "Insufficient token balance");
        
        require(
            token.transfer(owner(), _amount),
            "Token transfer failed"
        );
    }
    
    function decimals() public pure override returns (uint8) {
        return 18;
    }
}