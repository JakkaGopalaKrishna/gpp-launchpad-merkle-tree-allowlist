import { useEffect, useState } from "react";
import { ethers } from "ethers";
import { getContract } from "../lib/contract";
import { getMerkleProof } from "../lib/merkle";

export default function MintPanel() {
  const [quantity, setQuantity] = useState(1);
  const [minted, setMinted] = useState(0);
  const [saleState, setSaleState] = useState("");
  const [loading, setLoading] = useState(false);

  async function loadData() {
    const contract = await getContract();
    const mintedCount = await contract.totalMinted();
    const state = await contract.saleState();

    setMinted(Number(mintedCount));
    setSaleState(
      state === 0 ? "Paused" : state === 1 ? "Allowlist" : "Public"
    );
  }

  async function mint() {
    try {
      setLoading(true);
      const contract = await getContract();
      const price = await contract.price();
      const totalValue = price * BigInt(quantity);

      if (saleState === "Allowlist") {
        const accounts = await window.ethereum.request({
          method: "eth_accounts",
        });
        const proof = getMerkleProof(accounts[0]);

        await contract.allowlistMint(proof, quantity, {
          value: totalValue,
        });
      } else {
        await contract.publicMint(quantity, {
          value: totalValue,
        });
      }

      await loadData();
    } catch (err) {
      console.error(err);
    } finally {
      setLoading(false);
    }
  }

  useEffect(() => {
    loadData();
  }, []);

  return (
    <div>
      <p data-testid="mint-count">Minted: {minted}</p>
      <p data-testid="total-supply">10000</p>
      <p data-testid="sale-status">{saleState}</p>

      <input
        data-testid="quantity-input"
        type="number"
        min="1"
        max="5"
        value={quantity}
        onChange={(e) => setQuantity(Number(e.target.value))}
      />

      <button
        data-testid="mint-button"
        disabled={loading || saleState === "Paused"}
        onClick={mint}
      >
        Mint
      </button>
    </div>
  );
}
