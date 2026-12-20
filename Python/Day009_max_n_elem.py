# 252. Write a Python program to get the n maximum elements from a given list of numbers.
# Sample Output:
# Original list elements:
# [1, 2, 3]
# Maximum values of the said list: [3]
# Original list elements:
# [1, 2, 3]
# Two maximum values of the said list: [3, 2]
# Original list elements:
# [-2, -3, -1, -2, -4, 0, -5]
# Threee maximum values of the said list: [0, -1, -2]
# Original list elements:
# [2.2, 2, 3.2, 4.5, 4.6, 5.2, 2.9]
# Two maximum values of the said list: [5.2, 4.6]

a = [1, 2,3,-5,-35,4,-6, 3]
n = 3
max_values = sorted(a, reverse=True)[:n]
print(max_values)