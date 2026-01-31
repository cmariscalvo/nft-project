//SPDX-License-Identifier: MIT
pragma solidity >=0.8.24 <0.9.0;
import "forge-std/Script.sol";
import "../src/afluenteNFT.sol";
contract DeployNftCollection is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        AfluenteNFT afluenteNFT = new AfluenteNFT(
            "Venezia Collection",
            "VNZ",
            "ipfs://bafybeiafzfdcyli2zuwlyjszs4jjgxxee442le3wcszxnlaj45czs25gxu/"
        );

        vm.stopBroadcast();
    }
}