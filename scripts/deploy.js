async function main() {
  const NFT = await ethers.getContractFactory("MyNFT");
  const nft = await NFT.deploy(
    "My NFT",
    "MNFT",
    "ipfs://UNREVEALED_CID/"
  );
  await nft.deployed();
  console.log("Deployed to:", nft.address);
}

main();
