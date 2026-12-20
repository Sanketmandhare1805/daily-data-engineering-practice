# 254. Write a Python program to get the weighted average of two or more numbers.
# Sample Output:
# Original list elements:
# [10, 50, 40]
# [2, 5, 3]
# Weighted average of the said two list of numbers:
# 39.0
# Original list elements:
# [82, 90, 76, 83]
# [0.2, 0.35, 0.45, 32]
# Weighted average of the said two list of numbers:
# 82.97272727272727

a = [10, 50, 40]
b = [2, 5, 3]
weighted_avg = sum(x * y for x, y in zip(a, b)) / sum(b)
print(weighted_avg)