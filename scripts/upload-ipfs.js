import pinataSDK from "@pinata/sdk";
import fs from "fs";

const pinata = new pinataSDK(
  process.env.PINATA_API_KEY,
  process.env.PINATA_SECRET_API_KEY
);

await pinata.pinFromFS("./metadata");
