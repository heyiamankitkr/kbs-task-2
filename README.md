# Simple Voting Smart Contract

Welcome to my Simple Voting System! This is a Solidity-based project designed to run a fair and transparent election between two candidates on the blockchain.

The goal was to create a system where anyone can see the votes, but strict rules prevent anyone from cheating (like voting twice).

## How It Works

### 1. The Candidates
I kept it simple: there are two candidates.
- Candidate 1 (Vote ID: 1)
- Candidate 2 (Vote ID: 2)

You can see the live vote count for each candidate by clicking the candidate1Votes and candidate2Votes buttons. These are public, so the results are always transparent!

### 2. "One Wallet, One Vote" Rule
To ensure fairness, I implemented a strict rule: One wallet address = One vote.

- The Logic: I used a mapping (which acts like a checklist) to track who has voted.
- Why you don't see a button for it: I set the mapping to private. This hides the button from the user interface to keep things clean and neat, but the contract still checks this list in the background every time someone tries to vote. If you try to vote twice, the transaction will fail!

### 3. Administrator Control
As the deployer of the contract, I am the Admin (Owner).
- I have a special switch called setVotingStatus.
- I can turn voting ON (true) or OFF (false).
- Just like the voter list, I made the owner variable private so the interface isn't cluttered with unnecessary buttons, but the security check is still active.

---

## How to Test it in Remix

1. Deploy: Deploy the contract. You will automatically become the Admin.
2. Vote:
   - Enter 1 or 2 in the vote function box.
   - Click the button. The transaction should succeed.
3. Check Results: Click the blue candidate1Votes or candidate2Votes buttons to see the number go up.
4. Try Cheating: Try clicking the vote button again with the same wallet. It will fail (as expected).
5. Admin Power: Use setVotingStatus and pass false. Now, nobody can vote until you turn it back on!

---

