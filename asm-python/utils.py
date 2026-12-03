MENU_TEXT = """
+===========================+
|    Shape Generator        |
+===========================+
| 1. Triangle               |
| 2. Square                 |
| 3. Diamond                |
| 4. Trapezoid              |
| 5. Pentagon               |
| 6. Exit                   |
+===========================+
Choose option:
"""

# ANSI color codes
black = "\033[90m"
red = "\033[91m"
green = "\033[92m"
yellow = "\033[93m"
blue = "\033[94m"
magenta = "\033[95m"
cyan = "\033[96m"
white = "\033[97m"
reset = "\033[0m"


# ====================================================================
def get_valid_input(prompt, minimum, maximum):
    while True:
        print()
        size = input(prompt)

        try:
            size = int(size)
        except ValueError:
            print(f"Invalid size! Must be between {minimum} and {maximum}.")
            continue

        if size == 0:
            return 0

        if minimum <= size <= maximum:
            print()
            return size

        print(f"Invalid size! Must be between {minimum} and {maximum}.")
# ====================================================================


# ====================================================================
def get_user_symbol():
    symbol = input("Enter symbol to draw house: ")

    if symbol == "":
        return "*"

    return symbol[0]
# ====================================================================



# ====================================================================
def get_user_color():
    """
    Ask the user to choose a color.
    Returns:
        int: Selected color number (1-8)
    """
    while True:
        color_msg = (
    "+===========================+\n"
    "|       Choose color        |\n"
    "+===========================+\n"
    "| 1. Red                    |\n"
    "| 2. Green                  |\n"
    "| 3. Yellow                 |\n"
    "| 4. Blue                   |\n"
    "| 5. Magenta                |\n"
    "| 6. Cyan                   |\n"
    "| 7. White                  |\n"
    "| 8. Black                  |\n"
    "+===========================+\n"
    "  Choose option: "
)

        try:
            choice = int(input(color_msg))
            if 1 <= choice <= 8:
                return choice
            else:
                print("Invalid color! Please choose 1-8.")
        except ValueError:
            print("Invalid color! Please choose 1-8.")
# ====================================================================


# ====================================================================
def apply_color(color):
    """
    Apply the selected ANSI terminal color.

    Args:
        color (int): Color number (1-8)
    """
    if color == 1:
        print(red, end="")
    elif color == 2:
        print(green, end="")
    elif color == 3:
        print(yellow, end="")
    elif color == 4:
        print(blue, end="")
    elif color == 5:
        print(magenta, end="")
    elif color == 6:
        print(cyan, end="")
    elif color == 7:
        print(white, end="")
    elif color == 8:
        print(black, end="")
# ====================================================================



# ====================================================================
def reset_color():
    print(reset, end="")
# ====================================================================


def getInputs(shape_name, min, max):
    size = get_valid_input(
                f"Enter size to generate {shape_name} ({min}-{max}) | type 0 to go back to main menu: ",
                min,
                max,
            )
    
    if size == 0:
        return False

    symbol = input(f"Enter symbol to generate a {shape_name}: ")[0]

    if not symbol:
        symbol = "*"

    color = get_user_color()
    print("\n")

    return size, symbol, color