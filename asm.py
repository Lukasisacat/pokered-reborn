
import os
import sys
import re
import shlex
import shutil
import subprocess
import ast
import operator
from pathlib import Path

VERSION = "0.1"
ARCH = "GB"
LEVEL = "BEGINNER"
SOURCE = []
SOURCE_FILE = None
STEP_INDEX = 0
VARS = {}
VIRTUAL_CWD = None

ARCH_ALIASES = {
    "GB": "GB",
    "GAMEBOY": "GB",
    "GAME_BOY": "GB",
    "LR35902": "GB",
    "SLR35": "GB",
    "Z80": "Z80",
    "6502": "6502",
    "MOS6502": "6502",
    "68000": "68000",
    "M68000": "68000",
    "MOTOROLA": "68000",
}

INSTRUCTIONS = {
    "GB": {
        "LD": "Loads or copies data.",
        "LDH": "Transfers data using high-memory addressing.",
        "LDI": "Loads data and increments the address.",
        "LDD": "Loads data and decrements the address.",
        "ADD": "Adds values.",
        "ADC": "Adds values including the carry flag.",
        "SUB": "Subtracts a value.",
        "SBC": "Subtracts including the carry flag.",
        "AND": "Performs a bitwise AND.",
        "OR": "Performs a bitwise OR.",
        "XOR": "Performs a bitwise XOR.",
        "CP": "Compares values without storing the subtraction result.",
        "INC": "Increases a value by one.",
        "DEC": "Decreases a value by one.",
        "JP": "Jumps to another program location.",
        "JR": "Jumps relative to the current location.",
        "CALL": "Calls a subroutine.",
        "RET": "Returns from a subroutine.",
        "RETI": "Returns from an interrupt and enables interrupts.",
        "PUSH": "Pushes a register pair onto the stack.",
        "POP": "Restores a register pair from the stack.",
        "HALT": "Halts CPU execution until an interrupt.",
        "STOP": "Stops the CPU until a permitted wake-up event.",
        "NOP": "Does nothing.",
        "DI": "Disables interrupts.",
        "EI": "Enables interrupts.",
        "RLCA": "Rotates the accumulator left.",
        "RRCA": "Rotates the accumulator right.",
        "RLA": "Rotates the accumulator left through carry.",
        "RRA": "Rotates the accumulator right through carry.",
        "CPL": "Inverts all accumulator bits.",
        "SCF": "Sets the carry flag.",
        "CCF": "Inverts the carry flag.",
        "DAA": "Adjusts the accumulator for BCD arithmetic.",
        "BIT": "Tests a particular bit.",
        "SET": "Sets a particular bit.",
        "RES": "Resets a particular bit.",
        "SWAP": "Swaps the upper and lower nibbles.",
        "RLC": "Rotates bits left circularly.",
        "RRC": "Rotates bits right circularly.",
        "RL": "Rotates bits left through carry.",
        "RR": "Rotates bits right through carry.",
        "SLA": "Shifts bits left.",
        "SRA": "Shifts bits right while preserving the sign bit.",
        "SRL": "Shifts bits right and inserts zero.",
    },
    "Z80": {
        "LD": "Loads or copies data.",
        "LDIR": "Copies a block of memory repeatedly.",
        "LDDR": "Copies a block of memory backwards.",
        "ADD": "Adds values.",
        "ADC": "Adds with carry.",
        "SUB": "Subtracts values.",
        "SBC": "Subtracts with carry.",
        "AND": "Performs bitwise AND.",
        "OR": "Performs bitwise OR.",
        "XOR": "Performs bitwise XOR.",
        "CP": "Compares values.",
        "INC": "Increments a value.",
        "DEC": "Decrements a value.",
        "JP": "Jumps to an address.",
        "JR": "Jumps relative to the current address.",
        "CALL": "Calls a subroutine.",
        "RET": "Returns from a subroutine.",
        "PUSH": "Pushes data onto the stack.",
        "POP": "Restores data from the stack.",
        "HALT": "Halts the processor.",
        "NOP": "Does nothing.",
        "DI": "Disables interrupts.",
        "EI": "Enables interrupts.",
        "RST": "Calls a fixed restart address.",
    },
    "6502": {
        "LDA": "Loads the accumulator.",
        "LDX": "Loads the X register.",
        "LDY": "Loads the Y register.",
        "STA": "Stores the accumulator.",
        "STX": "Stores the X register.",
        "STY": "Stores the Y register.",
        "ADC": "Adds with carry.",
        "SBC": "Subtracts with carry.",
        "AND": "Performs bitwise AND.",
        "ORA": "Performs bitwise OR.",
        "EOR": "Performs bitwise XOR.",
        "CMP": "Compares the accumulator.",
        "CPX": "Compares the X register.",
        "CPY": "Compares the Y register.",
        "INC": "Increments memory.",
        "DEC": "Decrements memory.",
        "INX": "Increments X.",
        "INY": "Increments Y.",
        "DEX": "Decrements X.",
        "DEY": "Decrements Y.",
        "JMP": "Jumps to an address.",
        "JSR": "Calls a subroutine.",
        "RTS": "Returns from a subroutine.",
        "RTI": "Returns from an interrupt.",
        "PHA": "Pushes the accumulator onto the stack.",
        "PLA": "Pulls the accumulator from the stack.",
        "PHP": "Pushes processor status.",
        "PLP": "Restores processor status.",
        "BCC": "Branches if carry is clear.",
        "BCS": "Branches if carry is set.",
        "BEQ": "Branches if equal.",
        "BNE": "Branches if not equal.",
        "BMI": "Branches if negative.",
        "BPL": "Branches if positive.",
        "BVC": "Branches if overflow is clear.",
        "BVS": "Branches if overflow is set.",
        "NOP": "Does nothing.",
        "CLC": "Clears carry.",
        "SEC": "Sets carry.",
    },
    "68000": {
        "MOVE": "Copies data between registers and memory.",
        "MOVEQ": "Loads a small immediate value.",
        "LEA": "Loads an effective address.",
        "PEA": "Pushes an effective address onto the stack.",
        "ADD": "Adds values.",
        "ADDI": "Adds an immediate value.",
        "SUB": "Subtracts values.",
        "SUBI": "Subtracts an immediate value.",
        "AND": "Performs bitwise AND.",
        "OR": "Performs bitwise OR.",
        "EOR": "Performs bitwise exclusive OR.",
        "CMP": "Compares values.",
        "CLR": "Clears a value to zero.",
        "TST": "Tests a value.",
        "JMP": "Jumps to an address.",
        "JSR": "Calls a subroutine.",
        "RTS": "Returns from a subroutine.",
        "RTE": "Returns from an exception.",
        "BRA": "Branches unconditionally.",
        "BEQ": "Branches if equal.",
        "BNE": "Branches if not equal.",
        "BGT": "Branches if greater than.",
        "BLT": "Branches if less than.",
        "DBRA": "Decrements and branches.",
        "NOP": "Does nothing.",
        "LINK": "Creates a stack frame.",
        "UNLK": "Removes a stack frame.",
        "EXG": "Exchanges two registers.",
    },
}


def prompt():
    if VIRTUAL_CWD is not None:
        location = VIRTUAL_CWD
    else:
        location = os.getcwd().replace("\\", "/")
        if len(location) == 2 and location[1] == ":":
            location += "/"
    return f"CODER@WINDOWS:{location}/> "


def expand(text):
    def replace(match):
        name = match.group(1)
        return str(VARS.get(name, os.environ.get(name, match.group(0))))

    text = re.sub(r"%([A-Za-z_]\w*)%", replace, text)
    text = re.sub(r"\$([A-Za-z_]\w*)", replace, text)
    return text.replace("%CD%", os.getcwd())


def arguments(text):
    lexer = shlex.shlex(text, posix=True)
    lexer.whitespace_split = True
    lexer.commenters = ""
    lexer.escape = ""
    return list(lexer)


def translate_address(address):
    address = address.strip().upper()
    if address.startswith("0X"):
        address = address[2:]

    if not re.fullmatch(r"[0-9A-F]{4}", address):
        raise ValueError("INVALID ADDRESS: EXPECTED FOUR HEX DIGITS")

    return f"A:/{address[:2]}/{address[2:]}"


def virtual_cd(path):
    global VIRTUAL_CWD

    path = path.strip().replace("\\", "/").upper()

    if path in ("A:", "A:/"):
        print("NOT A USUABLE DIRECTORY")
        return

    if re.fullmatch(r"(?:0X)?[0-9A-F]{4}", path):
        path = translate_address(path)

    if path.startswith("A:/"):
        parts = path[3:].split("/")

        if len(parts) != 2 or not all(
            re.fullmatch(r"[0-9A-F]{2}", p) for p in parts
        ):
            print("INVALID VIRTUAL DIRECTORY")
            return

        VIRTUAL_CWD = path
        print("VIRTUAL DIRECTORY:", path)
        return

    if path == ".." and VIRTUAL_CWD:
        parent = VIRTUAL_CWD.rsplit("/", 1)[0]
        if parent == "A:":
            print("NOT A USUABLE DIRECTORY")
        else:
            VIRTUAL_CWD = parent
            print("VIRTUAL DIRECTORY:", parent)
        return

    if path.startswith("C:/") or path.startswith("C:\\"):
        path = path.replace("/", os.sep)
        try:
            os.chdir(path)
            VIRTUAL_CWD = None
            print(os.getcwd())
        except OSError as error:
            print(error)
        return

    if path == "C:":
        VIRTUAL_CWD = None
        print(os.getcwd())
        return

    print("INVALID VIRTUAL DIRECTORY")


def explain_line(line):
    clean = line.strip()

    if not clean or clean.startswith(";") or clean.startswith("*"):
        return

    clean = clean.split(";", 1)[0].strip()

    # Ignore labels and common assembler directives.
    if clean.endswith(":"):
        print("  Label: a named location in the program.")
        return

    match = re.match(r"([A-Za-z][A-Za-z0-9.]*)\s*(.*)", clean)
    if not match:
        print("  Unrecognized assembly syntax.")
        return

    op, operands = match.groups()
    op = op.upper()

    directives = {
        "SECTION": "Selects an assembly section.",
        "ORG": "Sets the assembly origin address.",
        "DB": "Defines one or more bytes.",
        "DW": "Defines one or more words.",
        "DS": "Reserves storage.",
        "EQU": "Defines a constant.",
        "INCLUDE": "Includes another source file.",
        "MACRO": "Begins a macro definition.",
        "ENDM": "Ends a macro definition.",
        "END": "Marks the end of source.",
        "ALIGN": "Aligns the next data or instruction.",
    }

    description = (
        INSTRUCTIONS.get(ARCH, {}).get(op)
        or directives.get(op)
    )

    if description:
        print(f"  {op}: {description}")

        if operands:
            if LEVEL == "BEGINNER":
                print(f"  Details: This operation uses {operands}.")
            elif LEVEL == "NOVICE":
                print(f"  Operands: {operands}")
            else:
                print(f"  Technical form: {op} {operands}")
    else:
        print(f"  Unknown or unsupported {ARCH} instruction: {op}")


def explain():
    if not SOURCE:
        print("No assembly file loaded.")
        return

    for number, line in enumerate(SOURCE, 1):
        clean = line.strip()
        if not clean:
            continue
        print(f"\n{number:04}: {clean}")
        explain_line(line)


def translate():
    if not SOURCE:
        print("No assembly file loaded.")
        return

    print("PSEUDOCODE:")
    for line in SOURCE:
        clean = line.strip().split(";", 1)[0].strip()

        if not clean:
            continue

        if clean.endswith(":"):
            print(f"\n# Program location: {clean[:-1]}")
            continue

        match = re.match(r"([A-Za-z][A-Za-z0-9.]*)\s*(.*)", clean)

        if not match:
            continue

        op, operands = match.groups()
        op = op.upper()

        desc = INSTRUCTIONS.get(ARCH, {}).get(op)

        if desc:
            print(f"# {desc}")
            print(f"{op.lower()}({operands})")
        else:
            print(f"# Untranslated: {clean}")


def list_source():
    if not SOURCE:
        print("No source loaded.")
        return

    for number, line in enumerate(SOURCE, 1):
        print(f"{number:04}: {line}", end="")


def step():
    global STEP_INDEX

    if not SOURCE:
        print("No source loaded.")
        return

    while STEP_INDEX < len(SOURCE):
        line = SOURCE[STEP_INDEX]
        STEP_INDEX += 1

        if not line.strip() or line.strip().startswith(";"):
            continue

        print(f"LINE {STEP_INDEX}: {line.strip()}")
        explain_line(line)
        return

    print("END OF SOURCE.")
    STEP_INDEX = 0


def load_file(filename):
    global SOURCE_FILE, STEP_INDEX

    try:
        with open(filename, "r", encoding="utf-8-sig") as file:
            SOURCE.clear()
            SOURCE.extend(file.readlines())
        SOURCE_FILE = os.path.abspath(filename)
        STEP_INDEX = 0
        print(f"Loaded {SOURCE_FILE}")
        print(f"{len(SOURCE)} lines.")
    except OSError as error:
        print("LOAD ERROR:", error)


def safe_calculate(expression):
    operators = {
        ast.Add: operator.add,
        ast.Sub: operator.sub,
        ast.Mult: operator.mul,
        ast.Div: operator.truediv,
        ast.FloorDiv: operator.floordiv,
        ast.Mod: operator.mod,
        ast.Pow: operator.pow,
        ast.BitAnd: operator.and_,
        ast.BitOr: operator.or_,
        ast.BitXor: operator.xor,
        ast.LShift: operator.lshift,
        ast.RShift: operator.rshift,
    }

    def evaluate(node):
        if isinstance(node, ast.Constant) and isinstance(
            node.value, (int, float)
        ):
            return node.value

        if isinstance(node, ast.Name) and node.id in VARS:
            return float(VARS[node.id])

        if isinstance(node, ast.UnaryOp):
            value = evaluate(node.operand)
            if isinstance(node.op, ast.USub):
                return -value
            if isinstance(node.op, ast.UAdd):
                return value
            if isinstance(node.op, ast.Invert):
                return ~int(value)

        if isinstance(node, ast.BinOp) and type(node.op) in operators:
            return operators[type(node.op)](
                evaluate(node.left), evaluate(node.right)
            )

        raise ValueError("Unsupported expression")

    tree = ast.parse(expression, mode="eval")
    return evaluate(tree.body)


def git(args):
    if not args:
        args = ["status"]

    if shutil.which("git") is None:
        print("Git is not installed or is not in PATH.")
        return

    try:
        subprocess.run(["git"] + args, check=False)
    except OSError as error:
        print("GIT ERROR:", error)


def compare(args):
    if len(args) < 2:
        print("Usage: COMPARE GB Z80")
        return

    first = ARCH_ALIASES.get(args[0].upper())
    second = ARCH_ALIASES.get(args[1].upper())

    if not first or not second:
        print("Unknown architecture.")
        return

    a = INSTRUCTIONS[first]
    b = INSTRUCTIONS[second]

    print(f"\n{first} vs {second}")

    common = sorted(set(a) & set(b))

    for instruction in common:
        print(f"\n{instruction}")
        print(f"  {first}: {a[instruction]}")
        print(f"  {second}: {b[instruction]}")

    print("\nThis compares instruction names and descriptions,")
    print("not binary encoding or complete CPU compatibility.")



def git_browser():
    if shutil.which("git") is None:
        print("Git is not installed or is not in PATH.")
        return

    try:
        result = subprocess.run(
            ["git", "rev-parse", "--show-toplevel"],
            capture_output=True, text=True, check=True
        )
        root = Path(result.stdout.strip()).resolve()
    except (subprocess.CalledProcessError, OSError):
        print("GITBROWSER: This directory is not inside a Git repository.")
        return

    def git_output(*args):
        result = subprocess.run(
            ["git", "-C", str(root), *args],
            capture_output=True, text=True
        )
        if result.returncode != 0 and result.stderr:
            print(result.stderr.strip())
        return result.stdout

    def get_files():
        output = git_output(
            "ls-files", "--cached", "--others",
            "--exclude-standard", "-z"
        )
        return sorted(set(p for p in output.split("\0") if p))

    def get_untracked():
        output = git_output(
            "ls-files", "--others", "--exclude-standard", "-z"
        )
        return set(p for p in output.split("\0") if p)

    current = ""
    print()
    print("GIT BROWSER")
    print("Repository:", root)
    print("Commands: LS, CD, UP, OPEN, LOAD, TREE, STATUS, LOG,")
    print("          DIFF, BRANCHES, HELP, BACK")
    print()

    while True:
        branch = git_output("branch", "--show-current").strip() or "(detached)"
        display = current or "/"
        try:
            command = input(f"GIT[{branch}]:{display}> ").strip()
        except (KeyboardInterrupt, EOFError):
            print()
            break

        if not command:
            continue

        try:
            parts = shlex.split(command)
        except ValueError as error:
            print("Syntax error:", error)
            continue

        action = parts[0].upper()
        args = parts[1:]

        if action in ("BACK", "EXIT", "QUIT", "Q"):
            break

        if action in ("HELP", "?"):
            print("LS [path]       List Git files and folders")
            print("CD <folder>     Enter a folder")
            print("UP              Go to parent folder")
            print("OPEN <item>     View a file or enter a folder")
            print("LOAD <item>     Load an assembly source file")
            print("TREE            List all repository files")
            print("STATUS          Show git status")
            print("LOG             Show recent commits")
            print("DIFF [file]     Show changes")
            print("BRANCHES        List branches")
            print("BACK            Return to ASM>")
            continue

        files = get_files()
        untracked = get_untracked()

        def entries(folder):
            prefix = folder + "/" if folder else ""
            directories = set()
            direct_files = []

            for filename in files:
                if not filename.startswith(prefix):
                    continue
                remainder = filename[len(prefix):]
                if not remainder:
                    continue
                if "/" in remainder:
                    directories.add(remainder.split("/", 1)[0])
                else:
                    direct_files.append(remainder)

            result = []
            for name in sorted(directories, key=str.lower):
                result.append(("DIR", name, prefix + name))
            for name in sorted(direct_files, key=str.lower):
                result.append(("FILE", name, prefix + name))
            return result

        def show_listing(folder):
            items = entries(folder)
            print()
            print("Repository:", root)
            print("Folder: /" + folder)
            if not items:
                print("(No Git files in this folder.)")
            for number, (kind, name, rel) in enumerate(items, 1):
                if kind == "DIR":
                    print(f" [{number}] <DIR>  {name}/")
                else:
                    marker = " [untracked]" if rel in untracked else ""
                    print(f" [{number}]        {name}{marker}")
            print()
            return items

        def resolve_item(value, folder):
            items = entries(folder)
            if value.isdigit():
                number = int(value)
                if 1 <= number <= len(items):
                    return items[number - 1][2]
                return None

            value = value.replace("\\", "/").strip("/")
            if not value or value.startswith("../") or value == "..":
                return None

            candidate = (folder + "/" + value).strip("/") if folder else value
            if candidate in files:
                return candidate

            if any(kind == "DIR" and rel == candidate
                   for kind, _, rel in entries(folder)):
                return candidate + "/"

            return None

        if action in ("LS", "DIR"):
            if args:
                requested = "/".join(args).strip("/")
                folder = (current + "/" + requested).strip("/") if current else requested
                if folder and not any(
                    filename.startswith(folder + "/") for filename in files
                ):
                    print("Folder not found in Git files.")
                    continue
                show_listing(folder)
            else:
                show_listing(current)
            continue

        if action in ("CD", "OPEN", "LOAD", "VIEW"):
            if not args:
                print(f"Usage: {action} <number or path>")
                continue

            item = resolve_item(" ".join(args), current)
            if item is None:
                print("Item not found in Git files.")
                continue

            if item.endswith("/"):
                current = item.rstrip("/")
                show_listing(current)
                continue

            if action == "CD":
                print("That item is a file, not a folder.")
                continue

            file_path = root / item

            if action == "LOAD":
                load_file(str(file_path))
                continue

            try:
                content = file_path.read_text(
                    encoding="utf-8", errors="replace"
                )
                print()
                print(f"--- {item} ---")
                lines = content.splitlines()
                for line in lines[:500]:
                    print(line)
                if len(lines) > 500:
                    print(f"... {len(lines) - 500} more lines.")
                print(f"--- END ({len(lines)} lines) ---")
            except OSError as error:
                print("Could not read file:", error)
            continue

        if action == "UP":
            current = current.rsplit("/", 1)[0] if "/" in current else ""
            show_listing(current)
            continue

        if action == "TREE":
            print()
            for filename in files:
                marker = " [untracked]" if filename in untracked else ""
                print(filename + marker)
            print()
            continue

        if action == "STATUS":
            git_output("status", "--short", "--branch")
            continue

        if action == "LOG":
            output = git_output("log", "--oneline", "--decorate", "-20")
            print(output or "No commits yet.")
            continue

        if action == "DIFF":
            if args:
                path = " ".join(args).replace("\\", "/").strip("/")
                if path.startswith("../") or path == "..":
                    print("Path must stay inside the repository.")
                    continue
                git_output("diff", "--", path)
            else:
                git_output("diff")
            continue

        if action in ("BRANCHES", "BRANCH"):
            git_output("branch", "--all")
            continue

        print("Unknown Git Browser command. Type HELP.")
    print("Leaving Git Browser.")


def help_menu():
    print("""
====================================================
                  ASM> HELP
====================================================

BASIC COMMANDS
  PRINT text             Display text
  LET x = expression     Assign a variable
  INPUT x                Ask for input
  SET x=value             Set a variable
  IF x == y THEN command Conditional command

BASH-STYLE COMMANDS
  ECHO text              Display text
  PWD                    Current directory
  LS                     List files
  CD path                Change directory
  CAT file               Display file
  CLEAR                  Clear screen

BATCH-STYLE COMMANDS
  DIR                    List files
  TYPE file              Display file
  COPY source dest       Copy file
  MKDIR directory        Create directory
  DEL file               Delete file
  REN old new            Rename file

ASSEMBLY COMMANDS
  ARCH GB|Z80|6502|68000
  ARCH SLR35             Select Game Boy
  LEVEL BEGINNER         Simple explanations
  LEVEL NOVICE           More technical explanations
  LEVEL ADVANCED         Technical descriptions
  LOAD file              Load assembly
  LIST                   Display assembly
  EXPLAIN                Explain assembly
  TRANSLATE              Produce pseudocode
  STEP                   Explain next instruction
  STEP RESET             Reset step position
  REGISTERS              Show CPU registers
  COMPARE GB Z80         Compare architectures

VIRTUAL ADDRESS SPACE
  CD 1234                Navigate to A:/12/34
  CD A:/12/34            Navigate to virtual address
  CD A:/                 Error: unusable directory
  CD C:/                 Return to physical filesystem

GIT
  GIT STATUS
  GIT LOG
  GIT DIFF
  GIT ADD .
  GIT COMMIT "message"
  GIT PULL
  GIT PUSH
  GIT BRANCH

SYSTEM
  HELP                   Show this screen
  EXIT                   Quit ASM>
====================================================
""")


def execute(raw):
    raw = expand(raw.strip())

    if not raw:
        return True

    if raw.startswith("!"):
        command = raw[1:].strip()
        if command:
            subprocess.run(command, shell=True)
        return True

    try:
        parts = arguments(raw)
    except ValueError as error:
        print("SYNTAX ERROR:", error)
        return True

    if not parts:
        return True

    cmd = parts[0].upper()
    args = parts[1:]
    rest = raw[len(parts[0]):].strip()

    global ARCH, LEVEL, STEP_INDEX

    if cmd in ("EXIT", "QUIT"):
        return False

    elif cmd in ("HELP", "?"):
        help_menu()

    elif cmd in ("CLEAR", "CLS"):
        os.system("cls" if os.name == "nt" else "clear")

    elif cmd in ("ECHO", "PRINT"):
        print(rest)

    elif cmd in ("LET", "SET"):
        text = rest
        if "=" not in text:
            print("Usage: LET name = value")
        else:
            name, value = text.split("=", 1)
            name = name.strip()
            value = expand(value.strip().strip('"'))

            try:
                VARS[name] = safe_calculate(value)
            except (ValueError, SyntaxError, ZeroDivisionError):
                VARS[name] = value

    elif cmd == "INPUT":
        if args:
            VARS[args[0]] = input(args[0] + ": ")
        else:
            print("Usage: INPUT variable")

    elif cmd == "PWD":
        print(VIRTUAL_CWD if VIRTUAL_CWD else os.getcwd())

    elif cmd in ("LS", "DIR"):
        if VIRTUAL_CWD:
            print("VIRTUAL ADDRESS:", VIRTUAL_CWD)
            print("No physical filesystem is attached to this address.")
        else:
            try:
                for item in os.listdir():
                    print(item)
            except OSError as error:
                print(error)

    elif cmd == "CD":
        if not args:
            print(os.getcwd())
        else:
            target = " ".join(args)
            if target.upper().startswith("A:/") or re.fullmatch(
                r"(?:0X)?[0-9A-Fa-f]{4}", target
            ) or target.upper() in ("A:", "A:/"):
                virtual_cd(target)
            elif VIRTUAL_CWD and target == "..":
                virtual_cd(target)
            else:
                try:
                    os.chdir(target)
                    global_dummy = None
                    globals()["VIRTUAL_CWD"] = None
                    print(os.getcwd())
                except OSError as error:
                    print("DIRECTORY ERROR:", error)

    elif cmd in ("CAT", "TYPE"):
        if not args:
            print("Usage: TYPE filename")
        elif VIRTUAL_CWD:
            print("Cannot read physical files from virtual address space.")
        else:
            try:
                print(Path(" ".join(args)).read_text(encoding="utf-8"))
            except OSError as error:
                print("FILE ERROR:", error)

    elif cmd == "COPY":
        if len(args) < 2:
            print("Usage: COPY source destination")
        elif VIRTUAL_CWD:
            print("Filesystem commands are unavailable in virtual space.")
        else:
            try:
                shutil.copy2(args[0], args[1])
                print("Copied.")
            except OSError as error:
                print(error)

    elif cmd == "MKDIR":
        if args and not VIRTUAL_CWD:
            try:
                Path(" ".join(args)).mkdir(parents=True, exist_ok=True)
                print("Directory created.")
            except OSError as error:
                print(error)
        else:
            print("Cannot create directories here.")

    elif cmd in ("DEL", "DELETE", "RM"):
        if not args or VIRTUAL_CWD:
            print("Usage: DEL filename (physical filesystem only)")
        else:
            try:
                Path(" ".join(args)).unlink()
                print("Deleted.")
            except OSError as error:
                print(error)

    elif cmd in ("REN", "RENAME"):
        if len(args) < 2 or VIRTUAL_CWD:
            print("Usage: REN oldname newname")
        else:
            try:
                Path(args[0]).rename(args[1])
                print("Renamed.")
            except OSError as error:
                print(error)

    elif cmd == "ARCH":
        if not args:
            print("Current architecture:", ARCH)
        else:
            selected = ARCH_ALIASES.get(args[0].upper())
            if selected:
                ARCH = selected
                print("Architecture:", ARCH)
            else:
                print("Available: GB, SLR35, Z80, 6502, 68000")

    elif cmd == "LEVEL":
        if args and args[0].upper() in (
            "BEGINNER", "NOVICE", "ADVANCED"
        ):
            LEVEL = args[0].upper()
            print("Explanation level:", LEVEL)
        else:
            print("Levels: BEGINNER, NOVICE, ADVANCED")

    elif cmd == "LOAD":
        if args:
            load_file(" ".join(args))
        else:
            print("Usage: LOAD filename")

    elif cmd == "LIST":
        list_source()

    elif cmd == "EXPLAIN":
        explain()

    elif cmd == "TRANSLATE":
        translate()

    elif cmd == "STEP":
        if args and args[0].upper() == "RESET":
            STEP_INDEX = 0
            print("Step position reset.")
        else:
            step()

    elif cmd == "REGISTERS":
        registers = {
            "GB": "A, F, B, C, D, E, H, L, AF, BC, DE, HL, SP, PC",
            "Z80": "A, F, B, C, D, E, H, L, IX, IY, SP, PC, I, R",
            "6502": "A, X, Y, SP, PC, P (status)",
            "68000": "D0-D7, A0-A7, PC, SR, USP"
        }
        print(ARCH, "registers:")
        print(registers[ARCH])

    elif cmd == "COMPARE":
        compare(args)

    elif cmd == "GITBROWSER":
        git_browser()
    elif cmd == "GIT":
        git(args)

    elif cmd == "IF":
        condition = rest
        match = re.match(
            r'(.+?)\s*(==|!=|>=|<=|>|<)\s*(.+?)\s+THEN\s+(.+)',
            condition,
            re.IGNORECASE
        )
        if not match:
            print('Usage: IF x == y THEN PRINT "Hello"')
        else:
            left, comparison, right, action = match.groups()
            left = expand(left.strip())
            right = expand(right.strip())

            try:
                left = safe_calculate(left)
            except (ValueError, SyntaxError):
                left = left.strip('"')

            try:
                right = safe_calculate(right)
            except (ValueError, SyntaxError):
                right = right.strip('"')

            operations = {
                "==": operator.eq,
                "!=": operator.ne,
                ">": operator.gt,
                "<": operator.lt,
                ">=": operator.ge,
                "<=": operator.le,
            }

            try:
                if operations[comparison](left, right):
                    execute(action)
            except TypeError:
                print("Cannot compare those values.")

    elif cmd == "GOTO":
        if args:
            execute(" ".join(args))
        else:
            print("Usage: GOTO command")

    else:
        # Native command fallback.
        # Prefix with ! to force native system execution.
        if VIRTUAL_CWD:
            print("Native commands unavailable in virtual address space.")
        else:
            try:
                subprocess.run(raw, shell=True, check=False)
            except OSError as error:
                print("COMMAND ERROR:", error)

    return True


def main():
    print("=" * 48)
    print(" ASM> - Assembly Learning Interpreter")
    print(" Version", VERSION)
    print(" BASIC + BASH + BATCH + ASSEMBLY")
    print("=" * 48)
    print("Default architecture: Game Boy LR35902")
    print("Type HELP for available commands.")
    print()

    while True:
        try:
            line = input(prompt())
            if not execute(line):
                break
        except KeyboardInterrupt:
            print("\nUse EXIT to quit.")
        except EOFError:
            break
        except Exception as error:
            print("ASM ERROR:", error)

    print("ASM> terminated.")


if __name__ == "__main__":
    main()
