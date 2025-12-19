def transpose(input):

    # detect if input is 1D or 2D
    if isinstance(input[0], list):
        # transpose the list of lists
        return [list(row) for row in zip(*input)]
    else:
        # transpose the list (treating it as a single column)
        return [[item] for item in input]

if __name__ == "__main__":
    print("Hello, World!")

    a = ["a", "b", "c", "d", "e", "f"]
    b = [["a", "b", "c"], ["d", "e", "f"]]

    out = transpose(a)
    print(out)
    # Expected output: [['a'], ['b'], ['c'], ['d'], ['e'], ['f']]

    out = transpose(b)
    print(out)
    # Expected output: [['a', 'd'], ['b', 'e'], ['c', 'f']]
