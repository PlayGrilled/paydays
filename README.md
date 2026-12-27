# $GRILLED paydays

A public record of every payday from [grilledcheese.fun](https://www.grilledcheese.fun), the arcade game on Base.

Each file in [`paydays/`](paydays) is the complete data behind one payday: the week it covers, the budgets, every
player's earnings, running totals, the raffle seed and the full Merkle tree. It's the same file the site serves at
`https://www.grilledcheese.fun/api/settlements/<number>`, copied here every day by a [workflow](.github/workflows/sync.yml),
so the history is kept outside the site too, and any later change to a file shows in this repo's history.

## Check a payday yourself

1. Open `paydays/<number>.json`. `root` is the payday's fingerprint, and `tx` is the transaction that posted it on Base.
2. Open that transaction on [Basescan](https://basescan.org): the root posted to the Pantry contract (`data.pantry`) must
   match `root`.
3. Rebuild the Merkle tree from `data.cumulative` (or check `data.tree`) and you get the same root, so nobody can change
   who earned what after it's posted.

Decisions about held shifts and linked wallets are listed at [grilledcheese.fun/reviews](https://www.grilledcheese.fun/reviews).

## Links

[Game](https://www.grilledcheese.fun) · [How payouts work](https://www.grilledcheese.fun/docs) ·
[Contracts](https://github.com/PlayGrilled/contracts) · [Kitchen (bugs and ideas)](https://github.com/PlayGrilled/kitchen)
