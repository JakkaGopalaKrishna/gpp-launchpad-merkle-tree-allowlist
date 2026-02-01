import { MerkleTree } from "merkletreejs";
import keccak256 from "keccak256";
import allowlist from "../../allowlist.json";

const leaves = allowlist.map(addr => keccak256(addr));
const tree = new MerkleTree(leaves, keccak256, { sortPairs: true });

export function getMerkleProof(address: string) {
  return tree.getHexProof(keccak256(address));
}
