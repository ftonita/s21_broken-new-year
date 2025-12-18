import jpype
import jpype.imports
from jpype.types import *

def count_ones(grid):
    total = 0
    for row in grid:
        total += row.count('0')
    return total

def main():
    with open("s21_parrot.txt") as f:
        lines = f.readlines()
    
    matrix = []
    for line in lines:
        row = [c for c in line[21:42] if c in '0CFFD']
        matrix.append(''.join(row))
    
    ones_count = count_ones(matrix)
    user = "ftonita"

    jpype.startJVM(
        "-Djava.library.path=/app",
        classpath=["/app/build"]
    )
    
    s21_Decoder = jpype.JClass("s21_Decoder")
    decoder = s21_Decoder()
    result = decoder.s21_decode(ones_count)
    print(f"S21 Result: {result}")
    
    jpype.shutdownJVM()

if __name__ == "__main__":
    main()
