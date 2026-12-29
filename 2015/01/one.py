def floor(arr):

    floor_key = {'(': 1,
                 ')': -1,
                 '\n': 0}

    return sum([floor_key[i] for i in arr])

if __name__ == "__main__":
    with open("input.txt") as f:
        solution = floor(f.read())

    print(solution)
