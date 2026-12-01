import numpy as np
with open("inputs/in_1.txt", 'r') as f:
    a = f.read().strip().split('\n')
    a = [int(i) for i in a]
    counts = np.unique(a, return_counts=True)
    sort = np.argsort(counts[1])
    print(f"Product of the highest IDs: {np.prod(counts[0][sort[-3:]])}")
    print(f"Product of the lowest IDs: {np.prod(counts[0][sort[:3]])}")