# Q263. Write a Python program to move the specified number of elements to the start of the given list.
# Sample Output:
# [4, 5, 6, 7, 8, 1, 2, 3]
# [6, 7, 8, 1, 2, 3, 4, 5]
# [1, 2, 3, 4, 5, 6, 7, 8]
# [1, 2, 3, 4, 5, 6, 7, 8]
# [8, 1, 2, 3, 4, 5, 6, 7]
# [2, 3, 4, 5, 6, 7, 8, 1]

l1 = [4, 5, 6, 7, 8, 1, 2, 3]
n = 3

l2 = l1[-n:] + l1[0:-n]

print(l2)