# Q264. Write a Python program to create a two-dimensional list from a given list of lists.
# Sample Output:
# [(1, 4, 7, 10), (2, 5, 8, 11), (3, 6, 9, 12)]
# [(1, 4), (2, 5)]

l1 = [[1, 2, 3],
      [4, 5, 6],
      [7, 8, 9],
      [10, 11, 12]]

l2 = list(zip(l1[0], l1[1], l1[2], l1[3]))

print(l2)