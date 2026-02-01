import { useAccount, useConnect } from "wagmi";
import { InjectedConnector } from "wagmi/connectors/injected";

export default function WalletConnect() {
  const { address, isConnected } = useAccount();
  const { connect } = useConnect({
    connector: new InjectedConnector(),
  });

  if (!isConnected) {
    return (
      <button
        data-testid="connect-wallet-button"
        onClick={() => connect()}
      >
        Connect Wallet
      </button>
    );
  }

  return (
    <div data-testid="connected-address">
      {address}
    </div>
  );
}
