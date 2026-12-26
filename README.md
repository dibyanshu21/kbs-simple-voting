# Simple Voting System (Solidity)

A simple smart contract built in Solidity for the Kharagpur Blockchain Society Core Team Selection (Task 2 - Part B).

## Features
- **One Vote Per Wallet:** Uses a `mapping(address => bool)` to ensure each Ethereum address can vote only once.
- **Two Candidates:** Supports voting for Candidate 1 or Candidate 2 (`vote(uint candidateId)`).
- **Live Results:** Read-only `getVotes()` function returns both candidates' vote counts.
- **Admin Voting Toggle (Bonus):** Only the contract deployer (`admin`) can turn voting on or off via `setVotingStatus(bool _status)`.

## How to Run & Test (Remix IDE)
1. Open [Remix IDE](https://remix.ethereum.org/).
2. Create a file named `SimpleVoting.sol` and paste the contract code.
3. Compile using Solidity compiler `^0.8.20`.
4. Go to **Deploy & Run Transactions** and click **Deploy**.
5. Test `vote(1)` or `vote(2)` across different test accounts, check results with `getVotes()`, and test toggling voting off with `setVotingStatus(false)`.
