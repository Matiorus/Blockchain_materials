// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

/**
 * @title Storage
 * @dev Store & retrieve value in a variable
 * @custom:dev-run-script ./scripts/deploy_with_ethers.ts
 */
contract UserProfile {
    address private  owner;
    string private  userName;
    uint256 public age;
    bool public isActive;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the contract owner");
        _;
    }

    constructor(string memory _name, uint256 _age){
        require(bytes(_name).length > 0, "Name cannot be empty");
        require(_age > 0 && _age <= 150, "Invalid age");

        owner = msg.sender;
        userName = _name;
        age = _age;
        isActive = true;
    }

    function updateProfile(string calldata _newName, uint256 _newAge) external onlyOwner  {
        userName = _newName;
        age = _newAge;
    }

    function updateProfile2(string calldata _newName, uint256 _newAge) internal   {

        require(bytes(_newName).length > 0, "Name cannot be empty");
        require(_newAge > 0 && _newAge <= 150, "Invalid age");

        userName = _newName;
        age = _newAge;
    }

    function getProfile() external view returns (string memory, uint256, bool)
    {
        return (userName, age, isActive);
    }



    function toggleActive() external {
        isActive =!isActive;
    }
}

contract ShoppingList {
    string[] private   items;

    function addItem(string calldata _item) external {
        items.push(_item);
    }

    function getItem(uint256 _index) external view returns (string memory){
        require(_index < items.length, "Out of bounds");
        return  items[_index];
    }

    function getCount() external view returns (uint256) {
        return items.length;
    }
}

contract x{
    struct Task {
        string text;
        bool completed;
    }
    mapping(address => Task) private contacts;
    
    event contactChanged(address indexed user, uint256 newCount);

    function setContact(string calldata _phone) external {

        contacts[msg.sender] = Task({
            text: _phone,
            completed: false
        });
        
    }

    function completeContact() external {
        contacts[msg.sender].completed = true;
    }

    function getMyContact() external view returns (Task memory) {
        return contacts[msg.sender];
    }

    function hasContact() external view returns (bool) {
        return bytes(contacts[msg.sender].text).length > 0;
    }


}

contract EventCounter{
    uint256 public count;
    address public owner;

    event CountChanged(address indexed user, uint256 newCount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function increment() external payable  {
        require(msg.value > 0, "Tip must be greater than 0");
        count += 1;
        emit CountChanged(msg.sender, count);
    }

    function reset() external onlyOwner {
        count = 0;
        emit CountChanged(msg.sender, count);
    }


}