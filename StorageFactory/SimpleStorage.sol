//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18; // this is the solidity version (any version above 0.8.18 will work

contract SimpleStorage {
    uint256 myfavouriteNumber = 5;

    // uint256[] listOfFavouriteNumbers;
    struct Person{
        uint256 favouriteNumber;
        string name;
    }

    // Person public myFriend = Person({favouriteNumber: 7, name: "Ed"});

    Person[] public listOfPeople;
    mapping (string => uint256) public nameToFavouriteNumber;

    function store(uint256 _favouriteNumber) public virtual {
        myfavouriteNumber = _favouriteNumber;
        retrieve();
    }

    function retrieve() public view returns (uint256){
        return myfavouriteNumber;
    }

    function addPerson(string memory _name, uint256 _favouriteNumber) public {
        listOfPeople.push(Person(_favouriteNumber, _name));
        nameToFavouriteNumber[_name] = _favouriteNumber;
    }
}