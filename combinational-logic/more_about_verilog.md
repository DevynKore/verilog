# More About Verilog

This is your first real complicated project in Verilog, so let's really dive in. We are going to cover **Continuous Assignment** and **Structural Verilog** as opposed to **Procedural Assignment** and **Behavioral Verilog**. Those concepts will come later in this lab.

As such, let's start with the two major concepts of **Continuous Assignment** and **Structural Verilog**, as they are foundational concepts upon which this lab is based. Thankfully, it's in the name! If only it were that easy...

## Continuous Assignment

This will likely be the stickiest point for many of you coming from regular programming languages like C, Python, Java, etc. Verilog is **not** procedural, (yes, even when using procedural assignment). There's no order of execution, there's no "entry point", there's no `main`. Verilog is a language designed and used to describe and construct physical electrical circuits. As such, it does not behave like a traditional programming language.

So, what do I mean by this? A way to think of it is that Verilog code effectively executes "all at once", but really if you can envision it in your mind's eye as if you are constructing a circuit and connecting wires, then you will be more successful. Let's look at an example to help drive this home.

```verilog
module demo1(
    input B, D,
    output A, C
);

    assign C = ~A;
    assign A = ~B & D;

endmodule
```

This, in a traditional programming language, would likely result in a runtime or compilation error, as we are "using" A before we "define it" in our statement for C. But, in reality, this Verilog is simply describing this circuit:

![Circuit](img/initial_layout.png)

As you can see, there *is* no "order" to any of this. We tell the system that A is composed of B and D, then C is composed of A. We have connected these things together with wires. Where you put the various chunks in physical space doesn't really matter. What we have area set of virtual *wires* (or, you may hear them called *nets* or something similar) that plug into structural chunks (OOH FORESHADOWING!). You're not describing a process with Verilog, but the Structure of a physical thing.

This will be a major shift in thinking for many of you. The things you write here will seem to behave very strangely until you get used to thinking about it all happening at once.

## Structural Verilog

The code block above is an example of something called "Structural Verilog" this is as opposed to "Behavioral Verilog" which will be the focus of the second ~1/2 of the lab. Structural Verilog is called so because you are actually describing the structure of the circuit, specifying individual and gates, wires, muxes, etc. Think of it as actually selecting a pile of discrete components and manually connecting them together.

Behavioral Verilog on the other hand, does as it hints -- you describe the behavior of the circuit. There are structures in Behavioral Verilog that will seem very familiar and look a lot like ones you would see in C or Java. We will cover these later in the lab.

## How to Write Structural Verilog

For these first labs, we will be dealing almost exclusively with `wire` type structures. To build up a structural assignment, we need to use the `assign` keyword. This will generally be the primary keyword you use. Type `assign <net> = <expression>;` for each of the various structural components of your circuit. Things declared as `input` or `output` without any other specifiers are by default `wire` data types.

Using last lab's tables, we know we can combine `&` (AND), `|` (OR), `^` (X-OR), and `~` (NOT) to build up our equations. The order of precedence is... [complicated](https://ieeexplore.ieee.org/document/8299595) -- so just use parens to force the order when you're unsure. This generally makes things easier to read at any rate.

When writing modules where there are intermediary components, say the carry bits in a ripple-carry adder, declare a new `wire` to hold the value, example:

```verilog
module intermediary_example(
    input in,
    output out
);

    wire between;

    other_mod one(
        .in(in),
        .out(between)
    );

    other_mod two(
        .in(between),
        .out(out)
    );

endmodule
```

## Something to Excite You

And, mind you, physical it actually will be! Here is the part where I try to impress on you just how mind blowingly cool this technology is that you have at your fingertips. Let's launch Vivado and build our circuit in reality. Create an empty project and add a single design source we shall call `top.v`. Put the content of `demo1` in this file, then add the following piece of code:

```verilog
module top(
    input [1:0] sw,
    output [1:0] led,
);
    demo1 uut(
        .B(sw[0]),
        .D(sw[1]),
        .A(led[0]),
        .C(led[1])
    );

endmodule
```

Alternatively, add the existing source `demo_top.v` to your project. Then, load in the `demo_constraints.xdc` file into Vivado. When you are done with this, hit the "Generate Bitstream" button and launch the runs as it asks. When it finishes, select the "Open Implemented Design" and hit OK.

It'll pop up with a device view, like seen below:

![Device view](img/device_view.png)

We will come back to this. First, in the panel on the left, hit the drop down next to "Open Elaborated Design" and click "Schematic" from there.

![Elaborated schematic](img/elab_schematic.png)

It will ask you if you want to close the other view first, hit Yes. You will now be presented with something that looks like this:

![Collapsed schematic](img/collapsed_schematic.png)

Click the "+" button in the top left corner. This will expand the schematic out to something like what you see below:

![Expanded schematic](img/expanded_schematic.png)

Hey! That looks an awful lot like my silly drawing up above. The tooling within Verilog translated our Verilog code into the virtual representation of a physical circuit. You can even see the little inverters and the AND gate exactly where we would expect to see them. *But we can go deeper*

Next, in the panel on the left, hit the drop down next to "Open Synthesized Design", then click "Schematic" from there and open the synthesized design:

![Synthesized schematic](img/synth_schematic.png)

Another block diagram appears -- similar to what we saw before, but there's a few notable differences that are important to talk about here. Let's look at the design here:

![Synthesized block design](img/synth_block_design.png)

Even though it looks really similar, we can no longer see the clear AND gate and inverter that we saw above! What gives? During this step of the RTL "compilation" process, we have mapped the design onto the resources available for the FPGA we are targeting. Remember when you selected the Basys3 board as the design target for this project? That means we have actually specified an exact chip (the one on the board) and that allows Vivado to know exactly what and where everything on the board is.

So what we are seeing in this schematic is exactly the hardware pieces that we are recruiting to achieve our simple design. The IBUF and OBUF components are input and output buffers, and are outside the scope of this class, but you can read about them [here](https://en.wikipedia.org/wiki/Digital_buffer). Then, there are two LUT instances -- LUT meaning Look Up Table. This is how FPGAs actually work, it's the secret sauce, the man behind the curtain.

Select one of the two LUTs. In the cell properties window in the bottom left of the Synthesized Design view, select Truth Table. Something like this should appear:

![LUT Equation](img/lut_equation.png)

You can select and compare the two LUTs and see that each is implementing the exact required logic to make A and C happen as specified by our design.

Finally, we can go back to the implemented design. Open that, and keep the device view open, the one we saw at the very beginning. if you look at the top left panel, you should see a drop down for Nets, open that, open `led_OBUF`, and select `led_OBUF[0]`, then click the "Auto-fit selection" option:

![Look at device view](img/expand_device_view.png)

This has now focused our view of the FPGA in on our selected OBUF. What we are seeing here is the exact physical layout of the piece of silicon that is the FPGA on the Basys3 board. Highlighted are the exact chunks of the FPGA that our RTL will be hooking together and loading equations into in order to achieve the structure we designed in our `top.v`. Click around this for a while and examine how each piece connects to each other. *You* are in complete control of this hardware. It can do anything and be anything. If you ask me, these are probably the single coolest things mankind has ever created.

