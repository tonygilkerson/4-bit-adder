# 4-Bit Relay Binary Adder — User Manual

Welcome to the **4-Bit Relay Binary Adder** (`v0.0.1`). Instead of hiding math inside microscopic silicon chips, this hardware computes real binary addition using **electromechanical relays** (`SR11-5V-200-2C-PH`), **flyback diodes** (`1N4003` / `1N4007`), **current-limiting resistors** (`470 Ω`), **LEDs**, **DIP switches**, and **gate groupings (`AND` and `XOR`)** that you can see, hear, and trace by hand.

Have a great day at work—here is a clean, ready-to-share version you can hand straight to friends and family.

---

## 1. How Binary Math Works (No Experience Required)

In everyday life, we use **decimal** (base-10) numbers because we have ten fingers. Each column from right to left multiplies by **10**:

* **Hundreds** ($10^2 = 100$) | **Tens** ($10^1 = 10$) | **Ones** ($10^0 = 1$)

Computers and relay circuits use **binary** (base-2) because electrical switches and relays naturally have two states: **ON (`1`)** or **OFF (`0`)**. Instead of multiplying columns by 10, each column from right to left multiplies by **2**:

* **Sixteens** ($2^4 = 16$) | **Eights** ($2^3 = 8$) | **Fours** ($2^2 = 4$) | **Twos** ($2^1 = 2$) | **Ones** ($2^0 = 1$)

To find the everyday number a lit row of binary lights represents, **add up the column values for every light that is ON**. For example, if the **8** light and **2** light are ON (and the others are OFF), the value is $8 + 2 = \mathbf{10}$.

### Why Is a "4-Bit Adder" Showing 5 Output Bits?

You enter two **4-bit** numbers (each from `0` to `15`). Just like adding two single-digit decimal numbers (`9 + 9 = 18`) can spill over into a second digit, adding two 4-bit numbers (`15 + 15 = 30`) can spill over into a 5th place value (**16**). The **Red** answer row includes that fifth **16s** position so large sums never overflow.

---

## 2. Board Layout: Like Addition on Paper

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

```

* **Yellow LEDs:** Echo **Number A** (left-to-right: `8 | 4 | 2 | 1`).
* **Green LEDs:** Echo **Number B** (left-to-right: `8 | 4 | 2 | 1`).
* **White LEDs:** Show the **carry-over** moving into the next column to the left (`1s` $\rightarrow$ `2s` $\rightarrow$ `4s` $\rightarrow$ `8s`, and out to the `16s` place). There is no manual carry-in switch—carries are generated automatically by the addition.
* **Red LEDs:** Show the **final sum** left-to-right (`16 | 8 | 4 | 2 | 1`).

---

## 3. Entering Numbers A and B (Lower-Right DIP Switches)

Look at the **two 4-switch DIP banks on the lower right** of the board:

* **Top bank:** **Number A**
* **Bottom bank:** **Number B**

For every switch:

* **Switch ON = `1**`
* **Switch OFF = `0**`

Each switch in a bank has a label underneath it. **Watch closely:** label `1` is the **largest** bit ($8$) and label `4` is the **smallest** bit ($1$), matching left-to-right reading order:

| Switch Label | Position | Binary Power | Value When **ON** (`1`) | Value When **OFF** (`0`) |
| --- | --- | --- | --- | --- |
| **1** *(Leftmost)* | MSB ($2^3$) | 8 | **8** | 0 |
| **2** | $2^2$ | 4 | **4** | 0 |
| **3** | $2^1$ | 2 | **2** | 0 |
| **4** *(Rightmost)* | LSB ($2^0$) | 1 | **1** | 0 |

### Quick Examples of Dialing In a Number

* **To enter `0`:** Set all four switches to **OFF** (`0 + 0 + 0 + 0 = 0`).
* **To enter `6`:** Turn **Switch 2** (`4`) and **Switch 3** (`2`) **ON** (`0 + 4 + 2 + 0 = 6`).
* **To enter `10`:** Turn **Switch 1** (`8`) and **Switch 3** (`2`) **ON** (`8 + 0 + 2 + 0 = 10`). As you flip `on-off-on-off`, the matching **Yellow** (or **Green**) LEDs light up `on-off-on-off` directly above.
* **To enter `15`:** Turn all four switches **ON** (`8 + 4 + 2 + 1 = 15`).

---

## 4. Step-by-Step: How to Run an Addition

1. **Clear both banks:** Flip all switches in **Number A** (top) and **Number B** (bottom) to **OFF** (`0`). All LEDs should be dark.
2. **Enter Number A:** Set the top DIP switches to your first number (`0–15`). Confirm the **Yellow** LEDs match your switch pattern left-to-right.
3. **Enter Number B:** Set the bottom DIP switches to your second number (`0–15`). Confirm the **Green** LEDs match your switch pattern left-to-right.
4. **Watch and listen:** As current energizes the relay coils (`SR11-5V-200-2C-PH`), you will hear soft mechanical clicks as contacts switch states and watch any **White** carry lights ripple left across columns.
5. **Read the Red sum LEDs:** Add the place values (`16`, `8`, `4`, `2`, `1`) of every **Red** LED that is **ON**.

### Try These Two Test Cases

* **Carry-over test (`1 + 1 = 2`):**
* Set **Number A** to `1` (only Switch `4` ON $\rightarrow$ rightmost Yellow LED ON).
* Set **Number B** to `1` (only Switch `4` ON $\rightarrow$ rightmost Green LED ON).
* In the `1s` column, `1 + 1 = 2` in decimal—which is `10` in binary (`0` in the `1s` place, carry `1` to the `2s` place).
* You will see the **White** carry LED light in the **`2s` column**, and the **Red `2` LED** light up at the bottom (`0 + 0 + 0 + 2 + 0 = 2`).


* **Bigger sum test (`10 + 5 = 15`):**
* Set **Number A** to `10` (`on-off-on-off` $\rightarrow$ Yellow LEDs `on-off-on-off`).
* Set **Number B** to `5` (`off-on-off-on` $\rightarrow$ Green LEDs `off-on-off-on`).
* Look at the **Red** LEDs (`16 | 8 | 4 | 2 | 1`): the **`8`**, **`4`**, **`2`**, and **`1`** Red LEDs light up (`8 + 4 + 2 + 1 = 15`).



---

## 5. Under the Hood: Why Relays, Diodes, and Resistors Are There

If someone asks how the board actually thinks without a CPU:

* **Relays (`SR11-5V-200-2C-PH`):** Electrically controlled mechanical switches. Passing current through a `5V` coil creates a magnetic field that pulls metal contacts into a new position—physicalizing `0` and `1` with real moving parts.
* **Logic Gates (`XOR` and `AND`):** Relays are wired into `XOR` ("exclusive OR") and `AND` gate groupings:
* An **`XOR` gate** outputs `1` when its two inputs are *different*—giving the column's sum bit (`0 ^ 0 = 0`, `1 ^ 0 = 1`, `0 ^ 1 = 1`, `1 ^ 1 = 0`).
* An **`AND` gate** outputs `1` only when *both* inputs are `1`—generating the **carry** bit when two `1`s collide (`1 & 1 = 1`).


* **Flyback Diodes (`1N4003` / `1N4007`):** Relay coils store magnetic energy. When a coil turns off, that energy tries to spike backward as a high-voltage surge. These diodes give that current a safe loop so it doesn't damage surrounding components.
* **Resistors (`470 Ω`):** Limit electrical current through paths such as LED indicators so they glow brightly without burning out.

*(Note: Once you have time later to add power-rail details for `J1` / `+5V` / `SWV` and any final touches, we can drop those right into a quick "Power & Care" box at the top.)*