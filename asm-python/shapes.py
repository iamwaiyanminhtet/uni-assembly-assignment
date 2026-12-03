from utils import get_valid_input, get_user_color, apply_color, reset_color, getInputs

################################################################################
def draw_triangle():
    while True:
        result = getInputs("triangle", 3, 10)
    

        if result == False:
            break

        if result :
            size, symbol, color = result

        apply_color(color)

        for i in range(size,0, -1):
            for j in range(i, 0, -1):
                print(f"{symbol}", end=" ")
            print()

        reset_color()
   
################################################################################


################################################################################
def draw_square():
     while True:
        result = getInputs("square", 2, 10)

        if result == False:
            break

        if result :
            size, symbol, color = result

        apply_color(color)

        generate_square(size, symbol)

        reset_color()


################################################################################


################################################################################
def draw_diamond():
    while True:
        result = getInputs("diamond", 3, 10)
        
        if result == False:
            break

        if result :
            size, symbol, color = result
        apply_color(color)

        print_diamond(size, symbol)

        reset_color()

def print_diamond(size, symbol):
    # ==========================
    # TOP HALF
    # ==========================
    for y in range(size):
        spaces = size - 1 - y
        symbols = 2 * y + 1

        print(" " * spaces, end="")
        print(symbol * symbols)

    # ==========================
    # BOTTOM HALF
    # ==========================
    for y in range(size - 2, -1, -1):
        spaces = size - 1 - y
        symbols = 2 * y + 1

        print(" " * spaces, end="")
        print(symbol * symbols)
    
################################################################################


################################################################################
def draw_trapezoid():
    while True:
        height = get_valid_input(
            "Enter height to generate trapezoid (3-10) | type 0 to go back to main menu: ",
            3,
            10,
        )

        if height == 0:
            return

        top_width = get_valid_input(
            "Enter top width (4-10): ",
            4,
            10,
        )

        if top_width == 0:
            return

        symbol = input("Enter symbol to generate a trapezoid: ")[0]

        color = get_user_color()
        print("\n")
        apply_color(color)

        print_trapezoid(height, top_width, symbol)

        reset_color()


def print_trapezoid(height, top_width, symbol):
    if height <= 0:
        return

    for row in range(1, height + 1):

        # Print leading spaces
        spaces = (height - row) * 2
        print(" " * spaces, end="")

        # Print symbols
        symbols = top_width + 2 * (row - 1)
        for _ in range(symbols):
            print(symbol, end=" ")

        print()

################################################################################


################################################################################
def draw_pentagon():
    while True:
        result = getInputs("pentagon", 2, 10)
        
        if result == False:
            break

        if result :
            size, symbol, color = result
        
        apply_color(color)
        
        # Draw roof
        print_pyramid(size, symbol)

        # Draw square base
        generate_square(size * 2 - 1, symbol)

        reset_color()


def print_pyramid(height, symbol):
    if height <= 0:
        return

    for row in range(1, height + 1):

        # Print leading spaces
        spaces = (height - row) * 2
        print(" " * spaces, end="")

        # Print symbols
        stars = (2 * row) - 1
        for _ in range(stars):
            print(symbol, end=" ")

        print()


def generate_square(size, symbol):
    for _ in range(size):
        print((symbol + " ") * size)
################################################################################

