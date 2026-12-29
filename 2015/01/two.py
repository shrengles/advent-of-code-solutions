def floor(arr):

    floor_key = {'(': 1,
                 ')': -1,
                 '\n': 0}

    return [floor_key[i] for i in arr]

def count(arr):
    index = 1
    total = 0
    for i, n in enumerate(arr):
        total += n
        if total == -1:
            return index
        else:
            index += 1
    return 0
        
if __name__ == "__main__":
    with open("input.txt") as f:
        sequence = floor(f.read())
        solution = count(sequence)

    print(solution)
