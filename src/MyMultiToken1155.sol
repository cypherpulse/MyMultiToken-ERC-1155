// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// Layout of the contract file:
// version
// imports
// errors
// interfaces, libraries, contract

// Inside Contract:
// Type declarations
// State variables
// Events
// Modifiers
// Functions

// Layout of Functions:
// constructor
// receive function (if exists)
// fallback function (if exists)
// external
// public
// internal
// private
// view & pure functions

import {ERC1155} from "openzeppelin-contracts/contracts/token/ERC1155/ERC1155.sol";
import {Ownable} from "openzeppelin-contracts/contracts/access/Ownable.sol";

/// @title MyMultiToken1155
/// @author Cypherpulse.base.eth
/// @notice A production-grade ERC-1155 contract for multi-token management
/// @dev Inherits from OpenZeppelin's ERC1155 and Ownable for access control
contract MyMultiToken1155 is ERC1155, Ownable {
    // Type declarations
    // Using constants for token IDs for clarity and immutability
    uint256 public constant ID_GOLD = 0;
    uint256 public constant ID_SILVER = 1;
    uint256 public constant ID_BRONZE = 2;

    // State variables
    // Base URI for token metadata
    string private sBaseUri;

    // Events
    // Using ERC1155 events: TransferSingle, TransferBatch, ApprovalForAll, URI

    // Modifiers
    // None additional needed beyond Ownable

    // Errors
    error MyMultiToken1155__NotOwner();

    // Functions

    /// @notice Constructor to initialize the contract
    /// @param initialOwner The address that will own the contract
    /// @param baseURI The base URI for token metadata
    constructor(address initialOwner, string memory baseURI) ERC1155(baseURI) Ownable(initialOwner) {
        sBaseUri = baseURI;
    }

    // External functions

    /// @notice Mints a single token ID to a specified address (owner only)
    /// @param to The address to mint to
    /// @param id The token ID to mint
    /// @param amount The amount to mint
    /// @param data Additional data
    function mint(address to, uint256 id, uint256 amount, bytes memory data) external {
        if (msg.sender != owner()) revert MyMultiToken1155__NotOwner();
        _mint(to, id, amount, data);
    }

    /// @notice Batch mints multiple token IDs to a specified address (owner only)
    /// @param to The address to mint to
    /// @param ids The token IDs to mint
    /// @param amounts The amounts to mint for each ID
    /// @param data Additional data
    function mintBatch(address to, uint256[] memory ids, uint256[] memory amounts, bytes memory data) external {
        if (msg.sender != owner()) revert MyMultiToken1155__NotOwner();
        _mintBatch(to, ids, amounts, data);
    }

    /// @notice Sets the base URI for token metadata (owner only)
    /// @param newBaseURI The new base URI
    function setBaseURI(string memory newBaseURI) external {
        if (msg.sender != owner()) revert MyMultiToken1155__NotOwner();
        sBaseUri = newBaseURI;
        emit URI(newBaseURI, 0); // Emit URI event for all tokens
    }

    // Public functions
    // None additional

    // Internal functions
    // None additional

    // Private functions
    // None additional

    // View & pure functions

    /// @notice Returns the base URI
    /// @return The base URI string
    function getBaseURI() public view returns (string memory) {
        return sBaseUri;
    }

    /// @notice Overrides ERC1155 uri function to return token-specific URI
    /// @param id The token ID
    /// @return The URI for the token
    function uri(uint256 id) public view override returns (string memory) {
        return string(abi.encodePacked(sBaseUri, Strings.toString(id), ".json"));
    }
}

// Import Strings for toString
import {Strings} from "openzeppelin-contracts/contracts/utils/Strings.sol";