from shapes import (
    draw_triangle,
    draw_square,
    draw_diamond,
    draw_trapezoid,
    draw_pentagon,
)

MENU = """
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
"""

def main():
    while True:
        print(MENU)

        try:
            choice = int(input("Choose a shape to generate: "))
        except ValueError:
            print("\nPlease choose a valid option!\n")
            continue

        match choice:
            case 1:
                draw_triangle()
            case 2:
                draw_square()
            case 3:
                draw_diamond()
            case 4:
                draw_trapezoid()
            case 5:
                draw_pentagon()
            case 6:
                print("\nThanks for using the program!")
                break
            case _:
                print("\nPlease choose a valid option!\n")


if __name__ == "__main__":
    main()