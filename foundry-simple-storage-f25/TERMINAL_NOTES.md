# Terminal Commands (session notes)

Date: 2025-12-08

Saved commands you ran during this session:

- `forge build`
- `cd /mnt/c/Users/yashm/OneDrive/Desktop/foundry-simple-storage-f25 && forge build`
- `rm /mnt/c/Users/yashm/OneDrive/Desktop/foundry-simple-storage-f25/test/Counter.t.sol`
- `forge script script/DelployFundMe.s.sol:DeployFundMe \
  --rpc-url http://127.0.0.1:8545 \
  --account defaultkey \
  --sender 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266 \
  --broadcast`
- `cd /mnt/c/Users/yashm/OneDrive/Desktop/foundry-simple-storage-f25 && forge build`
- `clear`
- `cast wallet list`
- `forge script script/DeploySimpleStorage.s.sol:DeploySimpleStorage \
  --rpc-url http://127.0.0.1:8545 \
  --account defaultkey \
  --sender 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266 \
  --broadcast`
- `source .env`
- `forge script/DeploySimpleStorage.s.sol:DeployFundMe --rpc-url http://127.0.0.1:8545 --account defaultKey --sender 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266 --broadcast` (❌ incorrect syntax)
- `cast send 0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512 "store(uint256)" 123 --rpc-url $RPC_URL --private-key $PRIVATE_KEY`
- `cast --to-base 0x000000000000000000000000000000000000000000000000000000000000007b dec`

Notes:
- The error came from a missing file (`Counter.sol`) and a typo in the script name (`Delploy...`).
- I removed the failing test and added `script/DeploySimpleStorage.s.sol` so you can deploy `SimpleStorage`.
- Fixed `.env` file format (removed spaces around `=`).
- Fixed `forge script` command syntax (missing `script` subcommand).
- Fixed `cast send` flag: `--private-key` (not `--privateKey`) and removed invalid `-U` flag.
- Used `cast --to-base` with target base `dec` to convert hex to decimal.