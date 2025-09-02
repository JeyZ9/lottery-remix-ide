// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
contract Lottery {
    address[] players;
    address public manager;
    uint public winerIndex;
    address public winerPlayer;
    uint public totalParticipant;

    constructor(){
        manager = msg.sender;
    }

    function random() private view returns (uint) {
        return uint(keccak256(abi.encodePacked(block.prevrandao, block.timestamp, players)));
    }

    function pickWinner() public {
        require(msg.sender == manager, "ONLY manager");
        uint index = random() % players.length;
        winerIndex = index;
        (bool success, ) = players[index].call{value: (address(this).balance)}("");
        require(success, "Transfer Failed"); 
        winerPlayer = players[index];
        players = new address[](0);
    }

    function enter() public payable  {
        require(msg.value >= 0.005 ether, "Plese enter more than 0.005 Ether!");
        players.push(msg.sender);
        totalParticipant = players.length;
    }
}