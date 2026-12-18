# Q261. Write a Python program to get the most frequent element in a given list of numbers.
# Sample Output:
# 2
# Original list:
# [2, 3, 8, 4, 7, 9, 8, 2, 6, 5, 1, 6, 1, 2, 3, 2, 4, 6, 9, 1, 2]
# Item with maximum frequency of the said list:
# 2
# Original list:
# [1, 2, 3, 1, 2, 3, 2, 1, 4, 3, 3]
# Item with maximum frequency of the said list:
# 3

l1 = [2, 3, 8, 4, 7, 9, 8, 2, 6, 5, 1, 6, 6, 6, 6, 1, 2, 3, 2, 4, 6, 9, 1, 2]

number = 0
max_count = 0

for i in range(len(l1)):
    count = 0

    for j in range(len(l1)):
        if l1[i] == l1[j]:
            count += 1

    if count > max_count:
        max_count = count
        number = l1[i]

print(number)