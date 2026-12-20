# 255. Write a Python program to perform a deep flattening of a list.
# Sample Output:
# Original list elements:
# [1, [2], [[3], [4], 5], 6]
# Deep flatten the said list:
# [1, 2, 3, 4, 5, 6]
# Original list elements:
# [[[1, 2, 3], [4, 5]], 6]
# Deep flatten the said list:
# [1, 2, 3, 4, 5, 6]

lst1 = [1, [2], [[3], [4], 5], 6]
flattened = []

def deep_flatten(lst):
    for i in lst:
        if isinstance(i, list):
            deep_flatten(i)
        else:
            flattened.append(i)

deep_flatten(lst1)
print(flattened)