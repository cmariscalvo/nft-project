//SPDX-License-Identifier: MIT
pragma solidity >=0.8.24 <0.9.0;
import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/utils/Strings.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract AfluenteNFT is ERC721, Ownable {

    using Strings for uint256;

    uint256 public constant MAX_SUPPLY = 10;
    uint256 public nftCounter = 0;
    string public baseURI;

    event MintNFT(address userAddress_, uint256 tokenId_);

    constructor(string memory name_, string memory symbol_, string memory baseURI_) ERC721(name_, symbol_) Ownable(msg.sender) {
        baseURI = baseURI_;
    }

    function mint() external{
        require(nftCounter < MAX_SUPPLY, "Max supply reached");
        _safeMint(msg.sender, nftCounter);
        emit MintNFT(msg.sender, nftCounter);
        nftCounter++;
    }

    function changeBaseURI(string memory newBaseURI) onlyOwner external {
        baseURI = newBaseURI;
    }

    function restablishCounter() onlyOwner external {
        nftCounter = 0;
    }

    function _baseURI() internal view override returns (string memory) {
        return baseURI;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId);

        string memory baseURI = _baseURI();
        return bytes(baseURI).length > 0 ? string.concat(baseURI, tokenId.toString(), ".json") : "";
    }





}