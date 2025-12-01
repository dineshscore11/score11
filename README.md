## 📋 **Contract Overview**

**Token Details:**
- **Name:** Score11
- **Symbol:** SCR
- **Total Supply:** 100,000,000 tokens (with 18 decimals)
- **Network:** BSC (Binance Smart Chain)
- **Standard:** ERC20 (OpenZeppelin)

## 🔐 **Key Features Implemented**

1. **OpenZeppelin Standards**
   - Uses battle-tested OpenZeppelin ERC20 contract
   - Ownable for admin access control
   - Built-in SafeMath (automatic in Solidity 0.8.0+)

2. **Initial Mint**
   - 100 million tokens minted to the deployer at contract creation
   - Deployer automatically becomes the owner/admin
   - Fixed supply (no additional minting capability)

3. **Withdraw Function**
   - withdrawStuckTokens(address _token, uint256 _amount)
   - Owner-only function to recover any ERC20 tokens accidentally sent to the contract
   - Proper security checks and access control

4. **Admin Controls**
   - Deployer is the admin/owner
   - Can withdraw stuck tokens
   - Can renounce ownership if needed (standard Ownable)
