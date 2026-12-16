#Q267. Write a Python program to get the cumulative sum of the elements of a given list.
# Sample Output:
# Original list elements:
# [1, 2, 3, 4]
# Cumulative sum of the elements of the said list:
# [1, 3, 6, 10]
# Original list elements:
# [-1, -2, -3, 4]
# Cumulative sum of the elements of the said list:
# [-1, -3, -6, -2]

a = [1, 2, 3, 4]
b = []
cum = 0

for i in a:
    cum = cum + i
    b.append(cum)

print(b)