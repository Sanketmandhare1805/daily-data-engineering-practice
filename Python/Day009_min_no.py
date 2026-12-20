# 253. Write a Python program to get the n minimum elements from a given list of numbers.
# Sample Output:
# Original list elements:
# [1, 2, 3]
# Minimum values of the said list: [1]
# Original list elements:
# [1, 2, 3]
# Two minimum values of the said list: [1, 2]
# Original list elements:
# [-2, -3, -1, -2, -4, 0, -5]
# Threee minimum values of the said list: [-5, -4, -3]
# Original list elements:
# [2.2, 2, 3.2, 4.5, 4.6, 5.2, 2.9]
# Two minimum values of the said list: [2, 2.2]

a = [1, 2,3,-5,-35,4,-6, 3]
n = 3
min_values = sorted(a)[:n]
print(min_values)