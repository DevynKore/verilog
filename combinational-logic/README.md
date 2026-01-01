# Week 4  - Combinatorial Logic

In this week's lab, we will investigate more advanced combinatorial logic equations and circuits. Now that you have the beginnings of understanding when it comes to Verilog, we can help you learn more in depth on the usage of verilog and digital logic.

We will be building a few more complicated circuits and discuss more about the physical structures of modern logic circuits, as well as real-life applications. Throughout the course of this lab, please refer to [more about verilog](./more_about_verilog.md) for additional information.

## Stairway Lights

To start, let's look at a contrived example. Imagine we want a to control a light switch from two different places -- like on a stairway, where one switch is at the top of the stairs and the other at the bottom. Initially, we may want to hook things up like this:

![stair switches off](img/stair_switch_off.png)

Say you wanted to go upstairs to bed. You would turn on the downstairs switch, and begin walking up the stairs. This will connect the power source through the switch and turns the bulb on:

![stair switch on](img/stair_switch_down_on.png)

You walk upstairs and flip the upstairs switch. This connects the power source through the switch and... well. Shoot. You can't turn the light off! No matter what you do, no matter what state the upstairs switch is in, the light remains on. The state table for our light looks rather a lot like that of the OR gate:

| Down | Up | Stair Light |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

Where if either switch is on, regardless of the other, the light is on. Obviously, this is *not* the behavior we want. Rather, we want this style of behavior:

| Down | Up | Stair Light |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

Where if only one of the two switches is on, *but not both* the light will be lit. In a house, we would wire this up like this:

![xor light switch](img/xor_switch.png)

Now, as we can see, if we were to flip the downstairs switch, there would be a path from the power through the switches, through the light, then to ground. And, when we get upstairs and flip that switch, the circuit is interrupted and the light goes out. You may notice, by comparing to previous week's lab, that this is the XOR truth table. This is a real example of how various logic equations can be used in the real world to solve actual problems.

**TASK**: The file `light.v` includes the skeleton of a Verilog module for you to implement. Go ahead and declare two inputs: `downstairs` and `upstairs` as well as one output `stair_light`. Then, using the syntax learned in the previous lab, implement this XOR light switch equation.

## Let's go bigger

>"Cool... so we can turn a stairway lightbulb on and off"
>
>\- You, probably.

Yes, actually, that is super cool. In fact, it is *foundational* cool, and I will show you how throughout the rest of this lab.

What if I told you that this light switch system is actually doing math? I know it sounds like a stretch, but let's walk through this. You ever heard the joke "There are 10 kinds of people in this world, those who understand binary and those who don't"? We're going to get you into that first category here.

The way we normally do math is in a system called Base Ten. That means there are ten different numbers in each digit. In our case, we represent them with the numbers 0 through 9. Since there are ten values in each digit, each place contains 10x the value of the previous, we call these the "one's place", "ten's place", "hundred's place", and so on:

```
1234
^^^^
|||└-: One's place
||└--: Ten's place
|└---: Hundred's place
└----: Thousand's place
```

That is to say: the decimal number 20 is 10 larger than 10. Even though we changed that number by a 1, it was in the tens place, so it got 1 * 10 bigger. Each number in a place is multiplied by its digit. So a 1 in the Thousand's place is actually worth 1000, not 1. This may seem like a whole lot of words to explain the readily obvious. But it is important we get down to the foundation of how a number represents its values in its digits, because we're about to switch bases. Computers think in binary, or Base Two. That means each digit can only contain two values: 0 and 1. That means we don't have the One's, Ten's, Hundred's, etc digit, we have the One's, Two's, Four's, Eight's, Sixteen's, etc. Because each digit is 2x as large as the last, as opposed to 10x with Base Ten.

```
0101
^^^^
|||└-: One's place
||└--: Two's place
|└---: Fours's place
└----: Eight's place
```

So just as we can get the value of `1234` as `(4 * 1) + (3 * 10) + (2 * 100) + (1 * 1000)`, we can ge the value of `0101` as `(1 * 1) + (0 * 2) + (1 * 4) + (0 * 8)`, or 5. Of course, 1234 is already decimal so it is fairly trivial for us to understand the value because we're used to thinking in it, but it still proves the point.

What on earth does this have to do with our light switch, though? Let's consider a *single digit* binary number. As we've described above, given it is Base Two, it can have two states: 0 or 1. Well... our light can either be off or on, so that maps pretty well. We can represent the state of our stair light with a single binary digit. What is `0 + 1` in binary? Thankfully this is exactly as straightforward as it looks: `1`. However, what happens if we do `1 + 1` -- well, now we get to the punchline of our joke, because that's `10`. Just like when you add `9 + 1 = 10` in decimal, we move to the next digit, since we are past the end of our base. `9 + 1` is actually `0, carry the 1`. That means, if we only have a single binary digit, `1 + 1 = 0`, since we can't carry the 1 to the next digit. Let's look at the results of a single digit binary summation in a table, where we are doing `A + B = Y`:

| A | B | Y |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

You may notice something: that's the output table for our properly wired switch from above.  So, long winded explanation aside, the XOR switch pattern for our stair light is doing binary addition of a single digit. It is *doing math*.

## Basic Adder

Some of you have likely noticed at this point that the lab is titled *Combinatorial Logic*, yet we have only "combined" one logic gate here today. I promised some "more advanced combinatorial logic equations and circuits", and you're right to demand them! Let's add one more thing into our... adder. Just how when doing addition in Base Ten we carry out to the next digit where `9 + 1 = 0 + carry the 1`, we do the same in binary. Let's look at the full truth table for an adder `A + B = Y`:

| A | B | Y | Carry |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

If we isolate just the carry bit, the table looks like this:

| A | B | Carry |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

Which, if you look at last week's lab, is the AND gate. That means we can have a single digit binary adder that looks like this:

![one bit adder](img/one_bit_block_diagram.png)

Where the logic equations are:

```
Y = A ^ B;
Carry = A & B;
```

**TASK:** You probably know what's coming now. There's an `adder.v` file with a stubbed out module for you to implement. Fill out the required equations and complete the implementation of the single bit adder.

## Full Adder

This lab is all about combinatorial logic, so let's slam two of these together to add two bit numbers together instead. We will call these four bits (two bits per number, two numbers) A, B, C, D:

```
B A  +  D C
```
I have assigned them in least to most significant digit to make the following diagrams easier to read.

![can't fit won't fit](img/cascade_fail.png)

Well... what on earth do we do with the carry signals? There's nowhere to put them, the second adder summing B + D cannot take into account the carry from the previous bit. If we look at the what this means, let's add the numbers `11 + 01`:

```
B A     D C
1 1  +  0 1

A + C = 0, carry 1
B + D = 1, carry 0

11 + 01 = 10
```

Sadly for our nice little two bit adder, this answer is completely wrong. Thankfully, we can return back to our decimal addition from elementary school for inspiration:

```
Step 1:
     v
C    
    12
+   19
------

9 + 2 = 11, or 1, carry the 10

Step 2:
    v
C   1
    1
+   11
------
1 + 1 + 1 = 3

= 31
```

Step 2 above has our secret. Notice how we combine the carry-out from the previous number (9 + 2) over on top of our second number (1 + 1). Therefore, to get the second digit in our base ten sum above, we actually needed to add *three* different numbers together, the ten's place from 12 and 19, as well as the carry from the 9 + 2.

All we have to do is the same to our 1-bit adder -- instead of summing just one bit from each number, we also need to include the carry in from the previous digit. In other words, we need to sum three bits together.

**TASK:** The truth table for this is below. Implement it in the file `full_adder.v`.

| A | B | Cin | Y | Cout |
|---|---|-----|---|------|
| 0 | 0 | 0   | 0 | 0    |
| 0 | 1 | 0   | 1 | 0    |
| 1 | 0 | 0   | 1 | 0    |
| 1 | 1 | 0   | 0 | 1    |
| 0 | 0 | 1   | 1 | 0    |
| 0 | 1 | 1   | 0 | 1    |
| 1 | 0 | 1   | 0 | 1    |
| 1 | 1 | 1   | 1 | 1    |

## Putting it all together

One of the defining characteristics of combinatorial logic is to be able to develop subsystems and click them together like Lego. If each module declares its inputs and outputs, you can mix and match them together to build up more and more complex functionality out of these building blocks. To complete this lab, you will do just this, combining all the functional blocks you have built into one larger system.

To do this, I will introduce the concept of "top level" RTL blocks. You can think of these like the main function in other programming languages, it's the entry point, as such even though there is no execution sequence like in software programming, where one instruction executes before another. The top level file will always combine all functional blocks in a design and map them to the hardware. Let's walk through doing that for our system here.

Let's pretend for a minute there's a customer strange enough to ask you and your design firm to do the following.

>Dear engineering peoples,
>
>I would like a single Basys3 board, where LD0 lights up with SW0 and SW1 as if they were upstairs and downstairs switches for a single stairway light. I would also like to see a simple one bit adder driving LD1 for sum and LD2 for carry out with SW2 and SW3 as A and B. Finally, I'd like to see LD3 and LD4 be the MSB and LSB of a two bit sum, with SW4/5 as the first number and SW6/7 the second.
>
>Thank you,  
>Joe Customer

Phew! Good thing they asked such a specific set of requirements that can so easily be solved with the blocks we've built in this lab. The first thing you do when putting together a top level design is plan out the IO. The customer in this case has been extremely specific about it, but let's still put together a table mapping out the purpose for each IO pin:

| Pin | Purpose | Direction |
|---|---|---|
|SW0|Downstairs light switch|IN|
|SW1|Upstairs light switch|IN|
|SW2|A for one bit adder|IN|
|SW3|B for one bit adder|IN|
|SW4|LSB of A for two bit adder|IN|
|SW5|MSB of A for two bit adder|IN|
|SW6|LSB of B for two bit adder|IN|
|SW7|MSB of B for two bit adder|IN|
|LD0|Stairway light|OUT|
|LD1|Y (sum output) of one bit adder|OUT|
|LD2|Carry out of one bit adder|OUT|
|LD3|LSB of two bit sum|OUT|
|LD4|MSB of two bit sum|OUT|

### Constraining our design

SW0? LD4? What on earth do these mean? We can see, physically, switches and LEDs labeled as such on our board. But, sadly, computers can't read and need us to hold their hands through everything. So, we can't just assume that Vivado or any other design tool will just know what we mean by any name for a pin. That's where constraint files come in. The board actually speaks a different language, one of block/pin names. For instance, the pin V17 is... you guessed it, SW0! So easy to remember, right? And obviously SW3 is W17 because of course it is. If you examine the PCB schematic for the Basys3 board, you can see these connections physically being made:

![Basys3 Schematic](img/basys_schematic.png)

So, our pin-to-function mapping has been decided by Digilent. How do we tell Vivado that we mean V17 when we say SW0? Constraints. Open up the included `constraints.xdc` file. We glossed over this one in the last lab, but you won't get so lucky twice. This file is directly taken from Digilent's own github repo, where they publish the default mappings for all of their boards, [here](https://github.com/Digilent/digilent-xdc/blob/master/Basys-3-Master.xdc).

What does this file actually say and mean? Let's look at one line here:

```
#set_property -dict { PACKAGE_PIN V17   IOSTANDARD LVCMOS33 } [get_ports {sw[0]}]
```

It's most simply read right to left. `get_ports` will pull a name from your top level RTL file (in our case, `top.v`) and then operate on it. We then call `set_property` on that pin, passing in a dictionary (key/value pairs) of properties:

- `PACKAGE_PIN V17` - This sets the `PACKAGE_PIN`, or the physical location of `sw[0]` to V17.
- `IOSTANDARD LVCMOS33` - This sets the `IOSTANDARD`, or the voltage level standard of the pin to `LVCMOS33`. Read more about voltage standards [here](https://en.wikipedia.org/wiki/Logic_level#Logic_voltage_levels). Effectively, we are declaring this to be a 3.3V logic level pin.

There are a ton of other things that can be done in these statements, but for the most part, during this lab, you will be simply uncommenting the lines that correspond to your design and making sure the names match to your top level file.

Go through the `constraints.xdc` file and uncomment all the I/O pins we need, based on the table we generated above. Once you are done, it will be time to start connecting modules together. To do this, we will take advantage of the modularity of Verilog. It's in the name of the syntax we use to write the files, which gives a hint to their intended use. Each `module` declares its inputs and outputs immediately in its instantiation. You can use these in other files, much like we saw in `test.v` during last week's lab.

We know our final design needs three main chunks:

- The light switch
- The partial adder
- Two bit adder

These are each in `light.v`, `adder.v`, and `full_adder.v`. Each of those files will have a single module declaration in it called `light`, `adder`, and `full_adder` respectively. We can reference these by those names in the `top.v` file to "create" or instantiate those modules over and over by different names, and wire them up to each other, or top level inputs and outputs.

As a start, let's go ahead and map in all of the I/O we decided on into our `top.v` file. We will need these inputs and outputs to match the names in our constraints file so that the place and route steps of synthesis will know how to wire things up. In addition, our constraints treat everything as a vector, or a bus of signals. In our I/O table, we can see we uses switches 0 through 7 (inclusive) and LEDs 0 through 4 (inclusive). So, remembering last week's lab, we will put those signals in MSB:LSB vectors:


```verilog
module top(
    input [7:0]sw,
    output [4:0]led
);

endmodule;
```

That covers our ports and their names. These will now map to the uncomment lines in our constraints file to allow the synthesizer to place and route our design to actual hardware. In addition, this gives us `wire` type elements to use in our module. Let's stick in the `light` module as an example:

```verilog
module top(
    input [7:0]sw,
    output [4:0]led
);
    light stair_light(
        .downstairs(sw[0]),
        .upstairs(sw[1]),
        .stair_light(led[0])
    );
endmodule;
```

In the above Verilog block, we've created an instance of `light` from `light.v` called `stair_light`. Then, in the parentheses that follow, we wire up the appropriate signals. For our design, as specified in the I/O table, we hook up the `downstairs` signal to `sw[0]`, the `upstairs` signal to `sw[1]`, and the `stair_light` signal to `led[0]`. Essentially, we directly translate our I/O table into Verilog.

**TASK:** Do this for the remaining modules. Keep in mind that there will be some inter-module signals to attach when constructing the two-bit adder. Try to figure out how to do this yourself, but please do ask for help if you are stuck. Once you are finished, use the instructions from the previous lab to load this design onto your board and demonstrate it to a TA or your lab professor.

# Lab Deliverables

1. Implemented light switch module in `light.v` described in [this section](#stairway-lights)
1. Implemented single bit adder in `adder.v` described in [this section](#basic-adder)
1. Implemented full adder in `full_adder.v` described in [this section](#full-adder)
1. Combine the three blocks above with the IO table provided in [this section](#putting-it-all-together)
1. Demonstrate the combined design to TA or lab professor
