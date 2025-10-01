// Licencia
// SPDX-License-Identifier: LGPL-3.0-only

// Version
pragma solidity 0.8.30;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";

// Contrato
contract CryptoReal is ERC20, Ownable, Pausable {

    // Construct
    constructor(address initialOwner) ERC20("MaxCrypto", "MXC") Ownable(initialOwner) {
        _mint(msg.sender, 1000 * 1e18);
    }

    // Variables
    mapping(address => bool) private blacklist;

    // Modifier
    // Check black list
    modifier checkBlacklist(address _account) {
        require(!blacklist[_account], "This address is in blacklist");
        _;
    }

    // Functions
    // Add to blacklist
    function addToBlacklist(address _account) external onlyOwner {
        blacklist[_account] = true;
    }

    // Remove from blacklist
    function removeFromBlacklist(address _account) external onlyOwner {
        blacklist[_account] = false;
    }

    // View blacklist status
    function isBlacklisted(address _account) public view returns (bool) {
        return blacklist[_account];
    }

    // Pause transactions
    function pauseTransactions() external onlyOwner{
        _pause();
    }

    // Unpause transactions
    function unPauseTransactions() external onlyOwner{
        _unpause();
    }

    // Save transfer
    function saveTransfer(address _toAccount, uint256 _amount) public checkBlacklist(_toAccount) whenNotPaused{   
        _transfer(msg.sender, _toAccount, _amount);  
    }

}