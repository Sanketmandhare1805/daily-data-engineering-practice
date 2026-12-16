# #268. Write a Python program to get a list with n elements removed from the left and right.
# Sample Output:
# Original list elements:
# [1, 2, 3]
# Remove 1 element from left of the said list:
# [2, 3]
# Remove 1 element from right of the said list:
# [1, 2]
# Original list elements:
# [1, 2, 3, 4]
# Remove 2 elements from left of the said list:
# [3, 4]
# Remove 2 elements from right of the said list:
# [1, 2]
# Original list elements:
# [1, 2, 3, 4, 5, 6]
# Remove 7 elements from left of the said list:
# [2, 3, 4, 5, 6]
# Remove 7 elements from right of the said list:
# [1, 2, 3, 4, 5]

a = [1, 2, 3, 4]
n = 2

print("Original list:", a)

print("Remove from left:", a[n:])

print("Remove from right:", a[:-n])