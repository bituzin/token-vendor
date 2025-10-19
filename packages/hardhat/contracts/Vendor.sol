pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading
// SPDX-License-Identifier: MIT

import "./YourToken.sol";

contract Vendor {
    YourToken public yourToken;
    uint256 public constant tokensPerEth = 100;
    
    event BuyTokens(address buyer, uint256 amountOfETH, uint256 amountOfTokens);
    event SellTokens(address seller, uint256 amountOfTokens, uint256 amountOfETH);

    constructor(address tokenAddress) {
        yourToken = YourToken(tokenAddress);
    }

    function buyTokens() public payable {
        require(msg.value > 0, "Send ETH to buy tokens");
        
        uint256 amountOfTokens = msg.value * tokensPerEth;
        
        require(
            yourToken.balanceOf(address(this)) >= amountOfTokens,
            "Vendor has insufficient tokens"
        );
        
        yourToken.transfer(msg.sender, amountOfTokens);
        
        emit BuyTokens(msg.sender, msg.value, amountOfTokens);
    }

    function sellTokens(uint256 amount) public {
        require(amount > 0, "Amount must be greater than 0");
        
        // Check if user has enough tokens
        require(
            yourToken.balanceOf(msg.sender) >= amount,
            "Insufficient token balance"
        );
        
        // Check if Vendor has enough ETH
        uint256 ethAmount = amount / tokensPerEth;
        require(
            address(this).balance >= ethAmount,
            "Vendor has insufficient ETH"
        );
        
        // Transfer tokens from user to Vendor
        require(
            yourToken.transferFrom(msg.sender, address(this), amount),
            "Transfer failed - check approval"
        );
        
        // Transfer ETH to user
        (bool success, ) = msg.sender.call{value: ethAmount}("");
        require(success, "ETH transfer failed");
        
        emit SellTokens(msg.sender, amount, ethAmount);
    }

    // Allow Vendor to receive ETH
    receive() external payable {}
}