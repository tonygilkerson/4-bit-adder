# 4-Bit Relay Binary Adder — User Manual

Welcome to the **4-Bit Relay Binary Adder** (`v0.0.1`). Instead of hiding math inside microscopic silicon chips, this hardware computes real binary addition using **electromechanical relays** (`SR11-5V-200-2C-PH`), **flyback diodes** (`1N4003` / `1N4007`), **current-limiting resistors** (`470 Ω`), **LEDs**, **DIP switches**, and **gate groupings (`AND` and `XOR`)** that you can see, hear, and trace by hand.

## Bit Naming & Worked Addition Examples

### How Bits Are Named (Place Values First)

Always refer to switch and LED positions by their **place value** (`8s`, `4s`, `2s`, `1s`, plus `16s` on the sum output) rather than raw switch numbers.

- **Reading direction:** Left-to-right is **MSB to LSB** (`8s` on the far left down to `1s` on the far right).
- **Switch state:** `ON` = `1` (adds that bit's place value); `OFF` = `0` (adds `0`).
- **Top bank (Number A):** 4-bit DIP switches with **Yellow** echo LEDs ordered left-to-right as **`8s, 4s, 2s, 1s`**.
- **Bottom bank (Number B):** 4-bit DIP switches with **Green** echo LEDs ordered left-to-right as **`8s, 4s, 2s, 1s`**.
- **Ripple carry (White LEDs):** Show carry bits moving from right (`1s`) toward left (`8s` / `16s`).
- **Sum output (Red LEDs):** 5-bit array ordered left-to-right as **`16s, 8s, 4s, 2s, 1s`** (supports sums up to `30`).
- **Formatting rule:** Write numbers and binary patterns in plain text, bold, or code blocks (for example, `1011` or **11**) rather than `$` LaTeX math.

| Left-to-Right Slot | Role  | Place Value | Value When `ON` (`1`) | Value When `OFF` (`0`) |
| :----------------- | :---- | :---------- | :-------------------- | :--------------------- |
| 1st (Far Left)     | MSB   | **`8s`**    | `8`                   | `0`                    |
| 2nd                | Bit 2 | **`4s`**    | `4`                   | `0`                    |
| 3rd                | Bit 1 | **`2s`**    | `2`                   | `0`                    |
| 4th (Far Right)    | LSB   | **`1s`**    | `1`                   | `0`                    |

---

### Example 1: No Carry (`9 + 2 = 11`, Binary `1001 + 0010 = 01011`)

1. **Set Number A (`9` = `1001`):** Set `8s` = `ON`, `4s` = `OFF`, `2s` = `OFF`, `1s` = `ON` (`8 + 0 + 0 + 1 = 9`).
   - **Yellow LEDs (`8s, 4s, 2s, 1s`):** `ON, OFF, OFF, ON`
2. **Set Number B (`2` = `0010`):** Set `8s` = `OFF`, `4s` = `OFF`, `2s` = `ON`, `1s` = `OFF` (`0 + 0 + 2 + 0 = 2`).
   - **Green LEDs (`8s, 4s, 2s, 1s`):** `OFF, OFF, ON, OFF`
3. **Check columns & result (`11` = `01011`):**
   - `1s` column: `1 + 0 = 1` (sum `1`, carry `0`)
   - `2s` column: `0 + 1 = 1` (sum `1`, carry `0`)
   - `4s` column: `0 + 0 = 0` (sum `0`, carry `0`)
   - `8s` column: `1 + 0 = 1` (sum `1`, carry out `0` to `16s`)
   - **Red sum LEDs (`16s, 8s, 4s, 2s, 1s`):** `OFF, ON, OFF, ON, ON` (`8 + 2 + 1 = 11`)

---

### Example 2: Ripple Carry Within 4 Bits (`5 + 7 = 12`, Binary `0101 + 0111 = 01100`)

1. **Set Number A (`5` = `0101`):** Set `8s` = `OFF`, `4s` = `ON`, `2s` = `OFF`, `1s` = `ON` (`0 + 4 + 0 + 1 = 5`).
   - **Yellow LEDs (`8s, 4s, 2s, 1s`):** `OFF, ON, OFF, ON`
2. **Set Number B (`7` = `0111`):** Set `8s` = `OFF`, `4s` = `ON`, `2s` = `ON`, `1s` = `ON` (`0 + 4 + 2 + 1 = 7`).
   - **Green LEDs (`8s, 4s, 2s, 1s`):** `OFF, ON, ON, ON`
3. **Trace carry & sum (`12` = `01100`):**
   - `1s` column: `1 + 1 = 2` -> sum `0` in `1s`, carry `1` to `2s`
   - `2s` column: `0 + 1 + carry 1 = 2` -> sum `0` in `2s`, carry `1` to `4s`
   - `4s` column: `1 + 1 + carry 1 = 3` -> sum `1` in `4s`, carry `1` to `8s`
   - `8s` column: `0 + 0 + carry 1 = 1` -> sum `1` in `8s`, carry out `0` to `16s`
   - **Red sum LEDs (`16s, 8s, 4s, 2s, 1s`):** `OFF, ON, ON, OFF, OFF` (`8 + 4 = 12`)

---

### Example 3: Overflow Into the `16s` Red LED (`9 + 8 = 17`, Binary `1001 + 1000 = 10001`)

1. **Set Number A (`9` = `1001`):** Set `8s` = `ON`, `4s` = `OFF`, `2s` = `OFF`, `1s` = `ON` (`8 + 0 + 0 + 1 = 9`).
   - **Yellow LEDs (`8s, 4s, 2s, 1s`):** `ON, OFF, OFF, ON`
2. **Set Number B (`8` = `1000`):** Set `8s` = `ON`, `4s` = `OFF`, `2s` = `OFF`, `1s` = `OFF` (`8 + 0 + 0 + 0 = 8`).
   - **Green LEDs (`8s, 4s, 2s, 1s`):** `ON, OFF, OFF, OFF`
3. **Trace carry & sum (`17` = `10001`):**
   - `1s` column: `1 + 0 = 1` (sum `1`, carry `0`)
   - `2s` column: `0 + 0 = 0` (sum `0`, carry `0`)
   - `4s` column: `0 + 0 = 0` (sum `0`, carry `0`)
   - `8s` column: `1 + 1 = 2` -> sum `0` in `8s`, carry out `1` into `16s`
   - **Red sum LEDs (`16s, 8s, 4s, 2s, 1s`):** `ON, OFF, OFF, OFF, ON` (`16 + 1 = 17`)

---

## How Binary Math Works (No Experience Required)

In everyday life, we use **decimal** (base-10) numbers because we have ten fingers. Each column from right to left multiplies by **10**:

- **Hundreds** (`10^2 = 100`) | **Tens** (`10^1 = 10`) | **Ones** (`10^0 = 1`)

Computers and relay circuits use **binary** (base-2) because electrical switches and relays naturally have two states: **ON (`1`)** or **OFF (`0`)**. Instead of multiplying columns by 10, each column from right to left multiplies by **2**:

- **Sixteens** (`2^4 = 16`) | **Eights** (`2^3 = 8`) | **Fours** (`2^2 = 4`) | **Twos** (`2^1 = 2`) | **Ones** (`2^0 = 1`)

To find the everyday number a lit row of binary lights represents, **add up the column values for every light that is ON**. For example, if the **8** light and **2** light are ON (and the others are OFF), the value is `8 + 2 = 10`.

### Why Is a "4-Bit Adder" Showing 5 Output Bits?

You enter two **4-bit** numbers (each from `0` to `15`). Just like adding two single-digit decimal numbers (`9 + 9 = 18`) can spill over into a second digit, adding two 4-bit numbers (`15 + 15 = 30`) can spill over into a 5th place value (**16**). The **Red** answer row includes that fifth **16s** position so large sums never overflow.

---

## Board Layout: Like Addition on Paper

The board is arranged in **vertical columns** so you can read it the same way you write out an addition problem on paper, from right (`1s`) to left (`16s`):

```text
Place Value:        16       8       4       2       1
                   (2^4)   (2^3)   (2^2)   (2^1)   (2^0)
──────────────────────────────────────────────────────────
Number A (Yellow):          [Y]     [Y]     [Y]     [Y]   (Top input echo)
Number B (Green):           [G]     [G]     [G]     [G]   (Middle input echo)
Carry-In (White):   [W]     [W]     [W]     [W]           (Ripple carry to the left)
──────────────────────────────────────────────────────────
Final Sum (Red):    [R]     [R]     [R]     [R]     [R]   (Bottom answer: 0–30)
