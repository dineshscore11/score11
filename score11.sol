// SPDX-License-Identifier: MIT
pragma solidity 0.8.29;

import "@openzeppelin/contracts@4.9.3/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts@4.9.3/access/Ownable2Step.sol";
import "@openzeppelin/contracts@4.9.3/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts@4.9.3/token/ERC20/IERC20.sol";

/**
 * @title Score11Token
 * @dev Production-ready ERC20 token
 * 
 * Token Details:
 * - Name: Score11
 * - Symbol: SCR
 * - Total Supply: 100,000,000 tokens (with 18 decimals)
 * - Network: Binance Smart Chain (BSC)
 * - Standard: ERC20 with OpenZeppelin v4.9.3
 * 
 */
contract Score11Token is ERC20, Ownable2Step {
    using SafeERC20 for IERC20;
    
    uint256 private constant INITIAL_SUPPLY = 100_000_000 * 10**18;

    constructor() ERC20("Score11", "SCR") Ownable2Step() {
        _mint(msg.sender, INITIAL_SUPPLY);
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

        token.safeTransfer(owner(), _amount);
    }

    /**
     * @dev Returns the number of decimals used for token representation
     * @return uint8 - 18 decimals
     */
    function decimals() public pure override returns (uint8) {
        return 18;
    }
}
