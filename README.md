# Your first peripheral: a coin counter

A 2–3 hour practice exercise (best done at a workshop) for new Bristol Silicon Society (BriSS) members. You'll design a tiny piece of real chip hardware in Verilog and prove it works with automated tests, in exactly the same way the teams build the chip's real peripherals.

👉 **Follow the tutorial:** [bristol-silicon.github.io/briss-docs/your-first-peripheral.html](https://bristol-silicon.github.io/briss-docs/your-first-peripheral.html)

## Quick start

1. Click **Use this template → Create a new repository** (top right). Put it under **your own account**, so you can't break anything.
2. In your new repo: **Code → Codespaces → Create codespace on main**. The first start takes 5–10 minutes.
3. In the terminal at the bottom, run:
   ```bash
   cd test && make
   ```
   You'll see **5 FAIL**. That's expected: you haven't built anything yet!
4. Open `src/peripheral.v` and follow the tutorial until you get **5 PASS**.

## What you're building

| Address | Name | What it does |
|---|---|---|
| 0x00 | COINS | **Read:** how many coins (0–255) |
| 0x04 | ADD | **Write:** add the number written to the coins |
| 0x08 | CLEAR | **Write:** set coins back to 0 |

After reset, coins = 0. The 8 output pins always show the count. Past 255 it wraps round (250 + 10 = 4).

## Files

| File | What it is |
|---|---|
| `src/peripheral.v` | **Your design.** The plug (ports) is done; you fill in the rest |
| `test/test.py` | The 5 tests (t1–t5) that check your design. You only change it for the optional challenge at the end |
| Everything else | Tiny Tapeout plumbing you can ignore for now |
