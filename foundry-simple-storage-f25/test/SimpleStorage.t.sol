// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {SimpleStorage} from "../src/SimpleStorage.sol";

contract SimpleStorageTest is Test {
    SimpleStorage public simpleStorage;

    // This function runs before each test
    function setUp() public {
        simpleStorage = new SimpleStorage();
    }

    // Test storing and retrieving a favorite number
    function testStoreAndRetrieve() public {
        uint256 favoriteNumber = 42;
        simpleStorage.store(favoriteNumber);
        assertEq(simpleStorage.retrieve(), favoriteNumber, "Favorite number should match what was stored");
    }

    // Test adding a single person
    function testAddPerson() public {
        string memory name = "Alice";
        uint256 favoriteNumber = 7;
        
        // Add a person
        simpleStorage.addPerson(name, favoriteNumber);
        
        // Verify the person was added to the mapping
        assertEq(
            simpleStorage.nameToFavoriteNumber(name), 
            favoriteNumber, 
            "Person's favorite number should be stored in mapping"
        );
        
        // Verify the person was added to the array
        (uint256 storedNumber, string memory storedName) = simpleStorage.listOfPeople(0);
        assertEq(storedNumber, favoriteNumber, "Stored number should match");
        assertEq(
            keccak256(bytes(storedName)), 
            keccak256(bytes(name)), 
            "Stored name should match"
        );
    }

    // Test adding multiple people
    function testMultiplePeople() public {
        // Add multiple people
        simpleStorage.addPerson("Alice", 7);
        simpleStorage.addPerson("Bob", 14);
        simpleStorage.addPerson("Charlie", 21);
        
        // Verify mapping entries
        assertEq(simpleStorage.nameToFavoriteNumber("Alice"), 7, "Alice's number should be 7");
        assertEq(simpleStorage.nameToFavoriteNumber("Bob"), 14, "Bob's number should be 14");
        assertEq(simpleStorage.nameToFavoriteNumber("Charlie"), 21, "Charlie's number should be 21");
        
        // Verify array contents
        (uint256 fav1, string memory name1) = simpleStorage.listOfPeople(0);
        (uint256 fav2, string memory name2) = simpleStorage.listOfPeople(1);
        (uint256 fav3, string memory name3) = simpleStorage.listOfPeople(2);
        
        // Verify first person
        assertEq(fav1, 7, "First person's number should be 7");
        assertEq(
            keccak256(bytes(name1)), 
            keccak256(bytes("Alice")), 
            "First person should be Alice"
        );
        
        // Verify second person
        assertEq(fav2, 14, "Second person's number should be 14");
        assertEq(
            keccak256(bytes(name2)), 
            keccak256(bytes("Bob")), 
            "Second person should be Bob"
        );
        
        // Verify third person
        assertEq(fav3, 21, "Third person's number should be 21");
        assertEq(
            keccak256(bytes(name3)), 
            keccak256(bytes("Charlie")), 
            "Third person should be Charlie"
        );
    }

    // Test that the favorite number is initially 0
    function testInitialFavoriteNumber() public {
        assertEq(simpleStorage.retrieve(), 0, "Initial favorite number should be 0");
    }
}