#Q269. Write a Python program to get every nth element in a given list.
# Sample Output:
# [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
# [2, 4, 6, 8, 10]
# [5, 10]
# [6]

a = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

print(a)
print(a[1::2])
print(a[4::5])
print(a[5::6])