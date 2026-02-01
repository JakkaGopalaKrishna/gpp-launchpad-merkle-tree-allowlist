// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/common/ERC2981.sol";
import "@openzeppelin/contracts/utils/cryptography/MerkleProof.sol";

contract MyNFT is ERC721, Ownable, ERC2981 {
    enum SaleState { Paused, Allowlist, Public }
    SaleState public saleState;

    uint256 public constant MAX_SUPPLY = 10000;
    uint256 public price;
    uint256 public totalMinted;
    uint256 public maxPerWallet = 5;

    bytes32 public merkleRoot;
    bool public isRevealed;

    string private baseURI;
    string private revealedURI;

    mapping(address => uint256) public walletMints;

    error SaleInactive();
    error InvalidProof();
    error ExceedsSupply();
    error ExceedsWalletLimit();
    error WrongValue();

    constructor(
        string memory name,
        string memory symbol,
        string memory unrevealedURI
    ) ERC721(name, symbol) {
        baseURI = unrevealedURI;
        saleState = SaleState.Paused;
        _setDefaultRoyalty(msg.sender, 500); // 5%
    }

    /* ---------- Minting ---------- */

    function allowlistMint(bytes32[] calldata proof, uint256 qty) external payable {
        if (saleState != SaleState.Allowlist) revert SaleInactive();
        _validateMint(qty);

        bytes32 leaf = keccak256(abi.encodePacked(msg.sender));
        if (!MerkleProof.verify(proof, merkleRoot, leaf)) revert InvalidProof();

        _mintTokens(qty);
    }

    function publicMint(uint256 qty) external payable {
        if (saleState != SaleState.Public) revert SaleInactive();
        _validateMint(qty);
        _mintTokens(qty);
    }

    function _validateMint(uint256 qty) internal {
        if (totalMinted + qty > MAX_SUPPLY) revert ExceedsSupply();
        if (walletMints[msg.sender] + qty > maxPerWallet) revert ExceedsWalletLimit();
        if (msg.value != price * qty) revert WrongValue();
    }

    function _mintTokens(uint256 qty) internal {
        walletMints[msg.sender] += qty;
        for (uint256 i = 0; i < qty; i++) {
            totalMinted++;
            _safeMint(msg.sender, totalMinted);
        }
    }

    /* ---------- Reveal ---------- */

    function reveal(string calldata finalURI) external onlyOwner {
        revealedURI = finalURI;
        isRevealed = true;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        require(_exists(tokenId));
        return string(
            abi.encodePacked(
                isRevealed ? revealedURI : baseURI,
                _toString(tokenId),
                ".json"
            )
        );
    }

    /* ---------- Admin ---------- */

    function setPrice(uint256 newPrice) external onlyOwner {
        price = newPrice;
    }

    function setMerkleRoot(bytes32 root) external onlyOwner {
        merkleRoot = root;
    }

    function setSaleState(SaleState state) external onlyOwner {
        saleState = state;
    }

    function withdraw() external onlyOwner {
        payable(owner()).transfer(address(this).balance);
    }

    function supportsInterface(bytes4 interfaceId)
        public view override(ERC721, ERC2981)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}
