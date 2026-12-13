## CDB cheat sheet

Commands are entered at the debugger prompt, such as `0:000>`.

### Start and stop

```text
cdb fizzbuzz.exe
```

At the initial break, set a breakpoint at `main` and run to it:

```text
bu fizzbuzz!main
g
```

| Command | Action |
|---|---|
| `g` | Continue running until the next breakpoint or program exit |
| `q` | Quit CDB |
| `qd` | Quit CDB and detach, leaving the program running |

### Step through instructions

| Command | Action |
|---|---|
| `t` | Execute one instruction; step into calls |
| `p` | Execute one instruction; step over calls |
| `gu` | Run until the current function returns |

After reaching `main`, use `t` repeatedly to step instruction by instruction.

### Breakpoints

```text
bu fizzbuzz!main     Set a breakpoint by symbol
bp 00007ff6`...      Set one by address
bl                   List breakpoints
bd 0                 Disable breakpoint 0
be 0                 Enable breakpoint 0
bc 0                 Clear breakpoint 0
```

### Inspect code and state

```text
u @rip L10           Disassemble 10 instructions at the current instruction
uf fizzbuzz!main     Disassemble the function
r                    Show registers
r rax                Show one register
? @r13               Evaluate a register's value
dq @rsp L8            Display 8 qwords at the stack pointer
k                    Show the call stack
lm                   List loaded modules
```

For symbols, add the folder containing the PDB and reload:

```text
.sympath+ C:\Users\matsp\Documents\development\GitHub\assemblyplay\win64
.reload /f
```